# Validation: totals reconcile, sample sizes, coverage, and a privacy scan.
# The privacy scan loads player name lists from the sources IN MEMORY ONLY and
# checks that none of them appear anywhere in this repository. Only counts are written.
source("R/00_setup.R")
chk <- list(); fail <- character()
ok <- function(cond, msg) { if (!isTRUE(cond)) fail <<- c(fail, msg); invisible(isTRUE(cond)) }

# ---- D1 reconciliation
t  <- read_csv(file.path(DATA_DIR, "d1_team_season.csv"), show_col_types = FALSE)
cf <- read_csv(file.path(DATA_DIR, "d1_conference_season.csv"), show_col_types = FALSE)
lg <- read_csv(file.path(DATA_DIR, "d1_league_season.csv"), show_col_types = FALSE)
g  <- read_csv(file.path(DATA_DIR, "d1_games.csv"), show_col_types = FALSE)
for (yr in unique(lg$season)) {
  ok(sum(t$PA[t$season == yr], na.rm = TRUE) == lg$PA[lg$season == yr], paste("D1 team PA != league PA", yr))
  ok(sum(cf$PA[cf$season == yr]) == lg$PA[lg$season == yr], paste("D1 conference PA != league PA", yr))
}
ok(all(t$H <= t$AB, na.rm = TRUE), "D1 hits exceed at-bats")
ok(all(t$PA >= t$AB, na.rm = TRUE), "D1 AB exceed PA")
ok(all(between(lg$K_pct, 0.12, 0.30)) && all(between(lg$BABIP, 0.28, 0.37)), "D1 league rates out of plausible range")
cov <- t %>% group_by(season) %>% summarise(teams = n(), median_G = median(G, na.rm = TRUE),
                                            teams_30G = sum(G >= 30, na.rm = TRUE),
                                            runs_games_vs_official = sum(RA, na.rm = TRUE) / sum(p_R, na.rm = TRUE))
chk$d1_coverage <- cov
chk$d1_games_with_scores <- g %>% count(season)
chk$d1_tied_games_excluded <- "Tied finals (138 across 2025-26 at last run) are dropped in 01_aggregate_d1.R as likely missing runs"
ok(sum(g$home_r == g$away_r) == 0, "D1 tied games should be excluded")
chk$d1_seven_inning_games <- g %>% count(season, sched)

# ---- NECBL reconciliation
nt <- read_csv(file.path(DATA_DIR, "necbl_team_season.csv"), show_col_types = FALSE)
nl <- read_csv(file.path(DATA_DIR, "necbl_league_season.csv"), show_col_types = FALSE)
ng <- read_csv(file.path(DATA_DIR, "necbl_games.csv"), show_col_types = FALSE)
ok(sum(nt$PA) == nl$PA, "NECBL team PA != league PA")
ok(sum(nt$R) == sum(nt$RA), "NECBL runs scored != runs allowed league-wide")
ok(nrow(nt) == 13, "NECBL should have 13 teams in 2026")
chk$necbl <- list(games_tracked = nrow(ng), games_complete = sum(ng$complete),
                  team_G_range = range(nt$G), pa_per_game = nl$PA / sum(ng$complete) / 2,
                  sf_recorded = nl$SF, note_sf = "TrackMan tables record no sacrifice flies; NECBL BABIP denominator omits SF")
ok(between(chk$necbl$pa_per_game, 33, 45), "NECBL PA per team-game implausible")

# ---- privacy scan (names never leave memory)
latest <- function(p) { f <- Sys.glob(p); f[which.max(file.mtime(f))] }
names_src <- c(
  unlist(map(c("2025", "2026"), function(yr) {
    b <- read_csv(latest(file.path(D1_ROOT, "raw/trumedia", yr, "PlayerTotals_batting_all_*.csv")),
                  col_select = "fullName", show_col_types = FALSE)$fullName
    p <- read_csv(latest(file.path(D1_ROOT, "raw/trumedia", yr, "PlayerTotals_pitching_all_*.csv")),
                  col_select = "fullName", show_col_types = FALSE)$fullName
    c(b, p)
  })),
  { pa <- readRDS(file.path(NECBL_ROOT, "processed", "pa_level_2026.rds")); c(pa$Batter, pa$Pitcher, pa$Catcher) })
norm <- function(x) str_squish(tolower(x))
nm <- unique(norm(names_src)); nm <- nm[str_count(nm, " ") >= 1 & nchar(nm) >= 7]
# "Last, First" variants too
flip <- str_match(nm, "^([^,]+),\\s*(.+)$"); nm <- unique(c(nm, ifelse(is.na(flip[, 1]), NA, paste(flip[, 3], flip[, 2])))) %>% na.omit()
# Names that are also team/place names would false-positive; drop those that equal a team name
team_names <- norm(c(t$team, nt$name))
nm <- setdiff(nm, team_names)

repo <- normalizePath(file.path(Sys.getenv("ANALYSIS_ROOT", "."), ".."))
files <- list.files(repo, recursive = TRUE, full.names = TRUE, all.files = FALSE)
files <- files[!grepl("node_modules|/dist/|\\.git/|\\.(png|jpg|jpeg|webp|woff2?|ico|pdf|rds)$|/lib/", files)]
hits <- 0L; hit_files <- character()
for (f in files) {
  txt <- norm(paste(readLines(f, warn = FALSE, encoding = "UTF-8"), collapse = " "))
  # fast prefilter on last-name tokens would be faster; fixed() matching over all names is fine at this size
  found <- nm[vapply(nm, function(n) grepl(n, txt, fixed = TRUE), logical(1))]
  if (length(found)) { hits <- hits + length(found); hit_files <- c(hit_files, sub(repo, "", f, fixed = TRUE)) }
}
chk$privacy <- list(names_checked = length(nm), files_scanned = length(files), matches = hits,
                    files_with_matches = unique(hit_files))
ok(hits == 0, paste("Privacy scan found possible player names in:", paste(unique(hit_files), collapse = ", ")))

chk$failures <- fail
jsonlite::write_json(chk, file.path(Sys.getenv("ANALYSIS_ROOT", "."), "output", "validation.json"), auto_unbox = TRUE, pretty = TRUE)
if (length(fail)) { message("VALIDATION FAILED:\n- ", paste(fail, collapse = "\n- ")); quit(status = 1) }
message("Validation passed: ", length(nm), " player names checked against ", length(files), " files, 0 matches")
