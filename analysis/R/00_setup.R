# Shared setup: packages, source paths, chart theme, helpers.
# Source files live OUTSIDE this repo and are read in place. Only team-,
# conference- and league-level aggregates are written to analysis/data/.

suppressPackageStartupMessages({
  library(dplyr); library(tidyr); library(readr); library(purrr)
  library(stringr); library(ggplot2); library(scales)
})

# ---- paths (override with environment variables) --------------------------
D1_ROOT    <- Sys.getenv("D1_SOURCE_ROOT",
                         "C:/Users/natha/Documents/northeastern-baseball-analytics/data")
NECBL_ROOT <- Sys.getenv("NECBL_SOURCE_ROOT",
                         "C:/Users/natha/Desktop/Gulls_ScoutDB_2026/data")

# Run scripts from the analysis/ folder (run_all.R does this), or set ANALYSIS_ROOT.
DATA_DIR  <- file.path(Sys.getenv("ANALYSIS_ROOT", "."), "data")
CHART_DIR <- file.path(Sys.getenv("ANALYSIS_ROOT", "."), "output", "charts")
TABLE_DIR <- file.path(Sys.getenv("ANALYSIS_ROOT", "."), "output", "tables")
INTER_DIR <- file.path(Sys.getenv("ANALYSIS_ROOT", "."), "output", "interactive")
for (d in c(DATA_DIR, CHART_DIR, TABLE_DIR, INTER_DIR)) dir.create(d, recursive = TRUE, showWarnings = FALSE)

ACCESSED <- "2026-12-22"   # date the source exports were read for this build

# ---- palette: the site's tokens. SVGs are post-processed so these hexes
# become CSS variables and the charts follow light/dark mode. ---------------
INK   <- "#102542"   # NCAA D1 (metal) series + text
SEAM  <- "#B3122B"   # NECBL (wood) series - the single accent
MUTED <- "#5B6880"   # secondary text, context marks
FAINT <- "#8592A8"   # de-emphasised marks
GRID  <- "#E4E8EF"   # gridlines

theme_scout <- function(base = 15) {
  theme_minimal(base_size = base, base_family = "sans") +
    theme(
      plot.title.position   = "plot",
      plot.caption.position = "plot",
      plot.title    = element_text(face = "bold", size = rel(1.25), colour = INK, margin = margin(b = 4)),
      plot.subtitle = element_text(colour = MUTED, size = rel(0.95), margin = margin(b = 10)),
      plot.caption  = element_text(colour = MUTED, size = rel(0.75), hjust = 0, margin = margin(t = 10)),
      axis.text     = element_text(colour = MUTED, size = rel(0.9)),
      axis.title    = element_text(colour = MUTED, size = rel(0.9)),
      panel.grid.major = element_line(colour = GRID, linewidth = 0.4),
      panel.grid.minor = element_blank(),
      strip.text    = element_text(colour = INK, face = "bold", hjust = 0, size = rel(0.95)),
      legend.position = "none",
      plot.margin = margin(8, 12, 8, 8)
    )
}

caption_src <- function(src) paste0("Source: ", src, ". Aggregated to team/league level; accessed ", ACCESSED, ". Chart: Nathan Grace.")

save_svg <- function(p, name, w = 8, h = 5) {
  f <- file.path(CHART_DIR, paste0(name, ".svg"))
  svglite::svglite(f, width = w, height = h, system_fonts = list(sans = "Arial"))
  print(p); invisible(dev.off())
  f
}

write_table <- function(df, name) write_csv(df, file.path(TABLE_DIR, paste0(name, ".csv")))

# ---- baseball helpers (pattern from the Gulls portal: sum counts, then rate)
safe_div <- function(n, d) ifelse(is.na(d) | d == 0, NA_real_, n / d)
ip_to_outs <- function(ip) { w <- floor(ip); w * 3 + round((ip - w) * 10) }

add_rates <- function(df) {
  df %>% mutate(
    K_pct   = safe_div(K, PA),
    BB_pct  = safe_div(BB, PA),
    HR_pct  = safe_div(HR, PA),
    BABIP   = safe_div(H - HR, AB - K - HR + SF),
    ISO     = safe_div((`2B` + 2 * `3B` + 3 * HR), AB),
    AVG     = safe_div(H, AB),
    OBP     = safe_div(H + BB + HBP, AB + BB + HBP + SF),
    SLG     = safe_div(H + `2B` + 2 * `3B` + 3 * HR, AB)
  )
}

# Privacy guard: refuse to write any table carrying player-identifying columns.
assert_no_player_cols <- function(df, label) {
  bad <- grep("player|batter|pitcher|catcher|fullname|abbrevname|jersey|bats|throws|_id$|playerid",
              names(df), ignore.case = TRUE, value = TRUE)
  bad <- setdiff(bad, c("pitcher_side"))
  if (length(bad)) stop(label, ": player-level columns present: ", paste(bad, collapse = ", "))
  invisible(df)
}

# ---- chart export ----------------------------------------------------------
# Every chart is saved twice:
#   <name>_full.svg  standalone file with headline, subtitle and source caption
#   <name>.svg       site version: headline/caption live in HTML (<figure>), and
#                    palette hexes become CSS variables so the chart follows dark mode
#   <name>.json      headline, subtitle, alt text, source, table file -> read by the site
THEME_VARS <- c("#102542" = "var(--c-ink)", "#B3122B" = "var(--c-seam)", "#5B6880" = "var(--c-muted)",
                "#8592A8" = "var(--c-faint)", "#E4E8EF" = "var(--c-grid)", "#FFFFFF" = "var(--c-paper)")

themeify_svg <- function(f) {
  x <- paste(readLines(f, warn = FALSE), collapse = "\n")
  for (hex in names(THEME_VARS)) x <- gsub(hex, THEME_VARS[[hex]], x, ignore.case = TRUE)
  x <- gsub("font-family: *(&quot;|\"|')?(Arial|sans)(&quot;|\"|')?", "font-family: var(--font-body)", x)
  # svglite pins each label to Arial's measured width; drop it so the page font sets natural widths
  x <- gsub(" textLength='[^']*' lengthAdjust='spacingAndGlyphs'", "", x)
  x <- sub("<svg ", "<svg role=\"img\" ", x)
  x <- sub("width='[0-9.]+pt' height='[0-9.]+pt'", "", x)          # size from viewBox + CSS
  x <- gsub("<rect[^>]*style='stroke: none; fill: var\\(--c-paper\\);'[^>]*/>", "", x)  # transparent bg
  x <- sub("<\\?xml[^>]*>\\s*", "", x)
  writeLines(x, f)
}

save_chart <- function(p, name, headline, subtitle, alt, source, table = NULL, w = 8, h = 5,
                       project = NULL, interactive = NULL) {
  full <- p + labs(title = str_wrap(headline, floor(w * 8.5)), subtitle = str_wrap(subtitle, floor(w * 11.5)), caption = str_wrap(caption_src(source), floor(w * 15)))
  save_svg(full, paste0(name, "_full"), w, h + 1)
  f <- save_svg(p + labs(title = NULL, subtitle = NULL, caption = NULL), name, w, h)
  themeify_svg(f)
  if (!is.null(table)) write_table(table, name)
  jsonlite::write_json(list(name = name, project = project, headline = headline, subtitle = subtitle,
                            alt = alt, source = source, accessed = ACCESSED,
                            table = if (!is.null(table)) paste0(name, ".csv"), interactive = interactive),
                       file.path(CHART_DIR, paste0(name, ".json")), auto_unbox = TRUE, pretty = TRUE)
  invisible(f)
}

write_findings <- function(project, x) {
  jsonlite::write_json(x, file.path(Sys.getenv("ANALYSIS_ROOT", "."), "output", paste0("findings_", project, ".json")),
                       auto_unbox = TRUE, pretty = TRUE, digits = 6)
}

SRC_D1    <- "NCAA Division I team-season totals and game scores compiled from TruMedia and TrackMan exports in the author's analytics portal"
SRC_NECBL <- "NECBL 2026 tracked games (TrackMan) compiled in the author's league database"

short_conf <- function(x) {
  x <- str_remove(x, " Conference$")
  recode(x, "Coastal Athletic Association" = "CAA", "Ivy Group" = "Ivy League",
         "Southwestern Athletic Conf." = "SWAC", "Metro Atlantic Athletic" = "MAAC",
         "The Summit League" = "Summit League", "Atlantic Sun" = "ASUN")
}
