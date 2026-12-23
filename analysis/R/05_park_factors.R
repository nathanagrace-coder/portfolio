# Project 3: Park factors - home/road run factors with bootstrap intervals and
# empirical-Bayes shrinkage toward 1.00, plus a year-to-year stability check (D1).
source("R/00_setup.R")
set.seed(2026)

pf_one <- function(home_tot, road_tot) mean(home_tot) / mean(road_tot)

# games: one row per team-game with total runs (rs + ra) and a home flag
park_table <- function(g, B = 2000) {
  g %>% group_by(team) %>% filter(sum(home) >= 5, sum(!home) >= 5) %>% group_modify(function(d, k) {
    h <- d$tot[d$home]; r <- d$tot[!d$home]
    boots <- replicate(B, pf_one(sample(h, replace = TRUE), sample(r, replace = TRUE)))
    tibble(home_G = length(h), road_G = length(r), pf_raw = pf_one(h, r),
           lo = quantile(boots, 0.05, na.rm = TRUE), hi = quantile(boots, 0.95, na.rm = TRUE), se = sd(boots[is.finite(boots)]))
  }) %>% ungroup()
}
# Empirical Bayes: true-spread variance = observed variance - mean sampling variance
shrink <- function(t) {
  v_true <- max(var(t$pf_raw) - mean(t$se^2), 0)
  t %>% mutate(weight = v_true / (v_true + se^2), pf_shrunk = 1 + weight * (pf_raw - 1))
}

# ---- NECBL 2026 --------------------------------------------------------------
ng <- read_csv(file.path(DATA_DIR, "necbl_team_games.csv"), show_col_types = FALSE) %>% mutate(tot = rs + ra)
names_ne <- read_csv(file.path(DATA_DIR, "necbl_team_season.csv"), show_col_types = FALSE) %>% select(team, name)
old <- read_csv(file.path(DATA_DIR, "necbl_park_factors_2021_2025.csv"), show_col_types = FALSE) %>%
  mutate(team = recode(team, OSW = "OCE"))           # Ocean State's older code
ne <- park_table(ng) %>% shrink() %>% left_join(names_ne, by = "team") %>% left_join(old, by = "team") %>%
  mutate(name = reorder(name, pf_shrunk))

p <- ggplot(ne, aes(y = name)) +
  geom_vline(xintercept = 1, colour = MUTED, linewidth = 0.4) +
  geom_segment(aes(x = lo, xend = hi, yend = name), colour = FAINT, linewidth = 2.2, lineend = "round") +
  geom_point(aes(x = pf_raw), colour = INK, size = 2, shape = 124) +
  geom_point(aes(x = pf_shrunk), colour = SEAM, size = 4.0) +
  geom_point(aes(x = park_factor_2021_2025), colour = INK, size = 2.8, shape = 1, stroke = 0.9, na.rm = TRUE) +
  annotate("text", x = 1, y = 13.6, label = "League average = 1.00", hjust = -0.05, size = 4.0, colour = MUTED) +
  scale_x_continuous(expand = expansion(mult = c(0.02, 0.04))) +
  coord_cartesian(clip = "off") +
  labs(x = "Run park factor (1.00 = league average)", y = NULL) +
  theme_scout(14) + theme(panel.grid.major.y = element_blank(), axis.text.y = element_text(colour = INK, size = 12),
                          axis.title.x = element_text(size = 13))
wide <- sum(ne$lo < 1 & ne$hi > 1)
save_chart(p, "park_factors_necbl",
  headline = sprintf("One summer can't pin down an NECBL park: %d of 13 intervals include league average", wide),
  subtitle = "Red dot: 2026 estimate shrunk toward 1.00. Gray bar: 90% interval. Tick: raw 2026 value. Ring: 2021–25 value. Factor = runs per game at home ÷ on the road.",
  alt = sprintf("Interval chart of 13 NECBL teams' 2026 run park factors. Shrunk estimates range from %.2f to %.2f; %d of 13 90%% intervals include 1.00. Hollow rings show the 2021 to 2025 portal values where available.",
                min(ne$pf_shrunk), max(ne$pf_shrunk), wide),
  source = paste0(SRC_NECBL, "; 2021–25 values from the same database's park factor table"),
  table = ne %>% arrange(desc(pf_shrunk)) %>% transmute(team = as.character(name), home_G, road_G,
            pf_raw = round(pf_raw, 3), lo90 = round(lo, 3), hi90 = round(hi, 3), pf_shrunk = round(pf_shrunk, 3),
            pf_2021_2025 = round(park_factor_2021_2025, 3)),
  w = 8, h = 5.6, project = "park-factors")

# ---- D1: per season, then the year-to-year correlation ----------------------
dg <- read_csv(file.path(DATA_DIR, "d1_team_games.csv"), show_col_types = FALSE) %>% mutate(tot = rs + ra)
d1 <- dg %>% group_by(season) %>% group_modify(~ park_table(.x, B = 500) %>% filter(home_G >= 15, road_G >= 15) %>% shrink()) %>% ungroup()
yy <- d1 %>% select(season, team, pf_raw, weight) %>% pivot_wider(names_from = season, values_from = c(pf_raw, weight)) %>%
  filter(!is.na(pf_raw_2025), !is.na(pf_raw_2026))
r_yy <- cor(yy$pf_raw_2025, yy$pf_raw_2026)
p2 <- ggplot(yy, aes(pf_raw_2025, pf_raw_2026)) +
  geom_hline(yintercept = 1, colour = GRID) + geom_vline(xintercept = 1, colour = GRID) +
  geom_abline(slope = 1, intercept = 0, colour = MUTED, linetype = "22", linewidth = 0.4) +
  geom_point(colour = INK, alpha = 0.45, size = 2.1, shape = 16) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE, colour = SEAM, linewidth = 1) +
  annotate("text", x = min(yy$pf_raw_2025), y = max(yy$pf_raw_2026), hjust = 0, vjust = 1, size = 4.4, colour = INK,
           label = sprintf("r = %.2f across %d teams", r_yy, nrow(yy))) +
  annotate("text", x = max(yy$pf_raw_2025), y = 1 + 0.98 * (max(yy$pf_raw_2025) - 1), hjust = 1, vjust = -0.6,
           size = 4.0, colour = MUTED, label = "Perfect repeat") +
  coord_equal() +
  labs(x = "2025 raw run park factor", y = "2026 raw run park factor") + theme_scout()
save_chart(p2, "park_factors_d1_stability",
  headline = sprintf("A D1 park factor from one season repeats only weakly the next (r = %.2f)", r_yy),
  subtitle = "Each dot is a D1 team with 15+ home and 15+ road games in both seasons. The red line is the fitted trend; the dashed line is a perfect repeat.",
  alt = sprintf("Scatter plot of %d D1 teams comparing 2025 and 2026 raw run park factors. Correlation is %.2f; the fitted line is much flatter than the perfect-repeat diagonal.", nrow(yy), r_yy),
  source = SRC_D1,
  table = yy %>% transmute(team, pf_2025 = round(pf_raw_2025, 3), pf_2026 = round(pf_raw_2026, 3)) %>% arrange(desc(pf_2026)),
  w = 6.5, h = 6.2, project = "park-factors")

write_findings("park_factors", list(
  necbl = ne %>% transmute(team = as.character(name), home_G, road_G, pf_raw, lo, hi, pf_shrunk, weight, park_factor_2021_2025),
  necbl_intervals_including_1 = wide, necbl_median_home_G = median(ne$home_G),
  d1_teams_both_seasons = nrow(yy), d1_year_to_year_r = r_yy,
  d1_median_weight = median(d1$weight), d1_teams_by_season = d1 %>% count(season),
  necbl_corr_2026_vs_2021_2025 = with(ne, cor(pf_raw, park_factor_2021_2025, use = "complete.obs"))))
message("park factors done")
