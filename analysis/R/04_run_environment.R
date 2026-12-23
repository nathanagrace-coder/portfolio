# Project 2: Run environment over time - league level for both leagues, D1 by conference.
# Data reach: D1 2025-2026 (two seasons), NECBL 2026 plus a pooled 2021-2025 reference value.
source("R/00_setup.R")

conf <- read_csv(file.path(DATA_DIR, "d1_conference_season.csv"), show_col_types = FALSE) %>%
  filter(conf != "Independent")
d1 <- read_csv(file.path(DATA_DIR, "d1_league_season.csv"), show_col_types = FALSE)

# Runs allowed per 9 innings from official pitching totals (complete seasons, every game)
w <- conf %>% select(season, conf, teams, RA9, outs) %>%
  pivot_wider(names_from = season, values_from = c(RA9, teams, outs)) %>%
  mutate(change = RA9_2026 - RA9_2025,
         short = short_conf(conf),
         short = reorder(short, RA9_2026))
lg25 <- d1$RA9[d1$season == 2025]; lg26 <- d1$RA9[d1$season == 2026]

p <- ggplot(w, aes(y = short)) +
  geom_vline(xintercept = lg26, colour = MUTED, linewidth = 0.4, linetype = "22") +
  geom_segment(aes(x = RA9_2025, xend = RA9_2026, yend = short), colour = FAINT, linewidth = 0.9) +
  geom_point(aes(x = RA9_2025), colour = FAINT, size = 2.4) +
  geom_point(aes(x = RA9_2026), colour = INK, size = 2.8) +
  annotate("text", x = lg26, y = 0.4, label = sprintf("D1 2026: %.2f", lg26), hjust = -0.05, vjust = 0,
           size = 4.0, colour = MUTED) +
  scale_x_continuous(limits = c(0, NA), expand = expansion(mult = c(0, 0.05))) +
  labs(x = "Runs allowed per 9 innings (gray = 2025, navy = 2026)", y = NULL) +
  theme_scout(14) + theme(panel.grid.major.y = element_blank(), axis.text.y = element_text(colour = INK, size = 11.5))

n_down <- sum(w$change < 0)
save_chart(p, "run_env_conference",
  headline = sprintf("Scoring dipped in %d of %d D1 conferences from 2025 to 2026; the league fell %.2f runs per nine",
                     n_down, nrow(w), lg25 - lg26),
  subtitle = "Runs allowed per 9 innings by conference, from official season pitching totals. Axis starts at zero.",
  alt = sprintf("Dumbbell chart of %d Division I conferences. Runs per nine innings ranged from %.2f to %.2f in 2026. Largest increase: %s (+%.2f). Largest decrease: %s (%.2f).",
                nrow(w), min(w$RA9_2026), max(w$RA9_2026), w$conf[which.max(w$change)], max(w$change),
                w$conf[which.min(w$change)], min(w$change)),
  source = SRC_D1,
  table = w %>% transmute(conference = conf, teams_2026, RA9_2025 = round(RA9_2025, 2), RA9_2026 = round(RA9_2026, 2),
                          change = round(change, 2), innings_2026 = round(outs_2026 / 3)) %>% arrange(desc(RA9_2026)),
  w = 8, h = 8.2, project = "run-environment")

# Spread: is the between-conference gap larger than the year-to-year change?
fit <- cor(w$RA9_2025, w$RA9_2026)

# League level across both leagues, with sourced rule-change markers (text, not data)
ne  <- read_csv(file.path(DATA_DIR, "necbl_league_season.csv"), show_col_types = FALSE)
ref <- read_csv(file.path(DATA_DIR, "necbl_reference_2021_2025.csv"), show_col_types = FALSE)
lvl <- tibble(
  series = c("NCAA D1", "NCAA D1", "NECBL", "NECBL"),
  period = c("2025", "2026", "2021–25 (pooled)", "2026"),
  runs_per_pa = c(d1$p_R[1] / d1$p_BF[1], d1$p_R[2] / d1$p_BF[2], ref$r_pa, ne$R_per_PA))
p2 <- ggplot(lvl, aes(runs_per_pa, interaction(period, series, sep = "  ·  "))) +
  geom_col(aes(fill = ifelse(series == "NECBL", SEAM, INK)), width = 0.6) +
  geom_text(aes(label = number(runs_per_pa, .001)), hjust = -0.15, size = 4.4, colour = INK) +
  scale_fill_identity() +
  scale_x_continuous(limits = c(0, NA), expand = expansion(mult = c(0, 0.15))) +
  scale_y_discrete(labels = function(x) sub("  ·  ", " ", sub("^(.*)  ·  (.*)$", "\\2 \\1", x))) +
  labs(x = "Runs per plate appearance", y = NULL) + theme_scout() +
  theme(panel.grid.major.y = element_blank(), axis.text.y = element_text(colour = INK, size = 13))
save_chart(p2, "run_env_league",
  headline = sprintf("NECBL runs per plate appearance fell from %.3f (2021–25) to %.3f in 2026; D1 stayed near %.3f",
                     ref$r_pa, ne$R_per_PA, d1$p_R[2] / d1$p_BF[2]),
  subtitle = "League runs per plate appearance. NECBL 2021–25 is one pooled value from the league constants table; bars start at zero.",
  alt = sprintf("Bar chart of runs per plate appearance: NCAA D1 2025 %.3f, D1 2026 %.3f, NECBL 2021 to 2025 pooled %.3f, NECBL 2026 %.3f.",
                lvl$runs_per_pa[1], lvl$runs_per_pa[2], lvl$runs_per_pa[3], lvl$runs_per_pa[4]),
  source = paste0(SRC_D1, "; NECBL 2021–25 league constants and ", SRC_NECBL),
  table = lvl %>% mutate(runs_per_pa = round(runs_per_pa, 4)), w = 8, h = 3.2, project = "run-environment")

write_findings("run_environment", list(
  d1_ra9 = c(`2025` = lg25, `2026` = lg26), conferences = nrow(w), conferences_down = n_down,
  conf_ra9_2026_range = range(w$RA9_2026), conf_corr_2025_2026 = fit,
  biggest_up = list(conf = w$conf[which.max(w$change)], change = max(w$change)),
  biggest_down = list(conf = w$conf[which.min(w$change)], change = min(w$change)),
  highest_2026 = list(conf = w$conf[which.max(w$RA9_2026)], ra9 = max(w$RA9_2026)),
  lowest_2026 = list(conf = w$conf[which.min(w$RA9_2026)], ra9 = min(w$RA9_2026)),
  runs_per_pa = lvl))
message("run environment done")
