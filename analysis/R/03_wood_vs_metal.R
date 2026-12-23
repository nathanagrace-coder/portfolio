# Project 1: Wood vs. metal - league-wide run environment, NECBL (wood) vs NCAA D1 (BBCOR metal).
source("R/00_setup.R")

d1 <- read_csv(file.path(DATA_DIR, "d1_league_season.csv"), show_col_types = FALSE) %>%
  mutate(R_per_PA = p_R / p_BF)                       # runs allowed per batter faced (official totals)
ne <- read_csv(file.path(DATA_DIR, "necbl_league_season.csv"), show_col_types = FALSE)
ref <- read_csv(file.path(DATA_DIR, "necbl_reference_2021_2025.csv"), show_col_types = FALSE)

lg <- bind_rows(
  d1 %>% transmute(group = paste("NCAA D1", season), league = "D1", season, PA, R_per_G, R_per_PA,
                   HR_pct, K_pct, BB_pct, BABIP, ISO, AVG, OBP, SLG),
  ne %>% transmute(group = "NECBL 2026", league = "NECBL", season, PA, R_per_G, R_per_PA,
                   HR_pct, K_pct, BB_pct, BABIP, ISO, AVG, OBP, SLG))

metrics <- c(R_per_G = "Runs per team-game", HR_pct = "Home runs per PA", K_pct = "Strikeout rate (K%)",
             BB_pct = "Walk rate (BB%)", BABIP = "BABIP", ISO = "Isolated power (ISO)")
long <- lg %>% select(group, league, all_of(names(metrics))) %>%
  pivot_longer(-c(group, league), names_to = "metric", values_to = "value") %>%
  mutate(metric_lab = factor(metrics[metric], levels = metrics),
         group = factor(group, levels = rev(c("NECBL 2026", "NCAA D1 2025", "NCAA D1 2026"))),
         label = case_when(metric %in% c("HR_pct", "K_pct", "BB_pct") ~ percent(value, accuracy = 0.1),
                           metric == "R_per_G" ~ number(value, accuracy = 0.01),
                           TRUE ~ sub("^0", "", number(value, accuracy = 0.001))),
         fill = ifelse(league == "NECBL", SEAM, ifelse(group == "NCAA D1 2025", FAINT, INK)))

p <- ggplot(long, aes(value, group)) +
  geom_col(aes(fill = fill), width = 0.62) +
  geom_text(aes(label = label), hjust = -0.12, size = 4.4, colour = INK) +
  scale_fill_identity() +
  scale_x_continuous(expand = expansion(mult = c(0, 0.32)), labels = NULL) +
  facet_wrap(~ metric_lab, scales = "free_x", ncol = 2) +
  labs(x = NULL, y = NULL) + theme_scout() +
  theme(panel.grid.major = element_blank(), axis.text.y = element_text(colour = INK, size = 12.5))

r26 <- lg %>% filter(group == "NCAA D1 2026"); rne <- lg %>% filter(group == "NECBL 2026")
ratio <- function(m) rne[[m]] / r26[[m]]
headline <- sprintf("NECBL hitters produced %s%% of D1's isolated power and scored %s fewer runs a game",
                    round(100 * ratio("ISO")), number(r26$R_per_G - rne$R_per_G, accuracy = 0.1))
tbl <- lg %>% select(group, PA, R_per_G, R_per_PA, HR_pct, K_pct, BB_pct, BABIP, ISO, AVG, OBP, SLG) %>%
  mutate(across(where(is.numeric) & !PA, ~ round(.x, 4)))
save_chart(p, "wood_vs_metal_rates",
  headline = headline,
  subtitle = "League-wide rates, all bars start at zero. Seam red = NECBL (wood); navy = NCAA D1 (BBCOR metal).",
  alt = paste0("Six small bar charts compare NECBL 2026 with NCAA Division I 2025 and 2026. ",
               "Runs per team-game: NECBL ", number(rne$R_per_G, .01), ", D1 2026 ", number(r26$R_per_G, .01), ". ",
               "Home runs per plate appearance: ", percent(rne$HR_pct, .1), " vs ", percent(r26$HR_pct, .1), ". ",
               "Strikeout rate: ", percent(rne$K_pct, .1), " vs ", percent(r26$K_pct, .1), ". ",
               "Walk rate: ", percent(rne$BB_pct, .1), " vs ", percent(r26$BB_pct, .1), ". ",
               "BABIP: ", number(rne$BABIP, .001), " vs ", number(r26$BABIP, .001), ". ",
               "ISO: ", number(rne$ISO, .001), " vs ", number(r26$ISO, .001), "."),
  source = paste(SRC_NECBL, "and", SRC_D1), table = tbl, w = 8, h = 6.2, project = "wood-vs-metal")

# Team-level overlap: where does every NECBL team sit inside the D1 team distribution?
d1t <- read_csv(file.path(DATA_DIR, "d1_team_season.csv"), show_col_types = FALSE) %>%
  filter(season == 2026, PA >= 1000) %>% transmute(league = "NCAA D1 2026", team, ISO, K_pct)
net <- read_csv(file.path(DATA_DIR, "necbl_team_season.csv"), show_col_types = FALSE) %>%
  transmute(league = "NECBL 2026", team = name, ISO, K_pct)
both <- bind_rows(d1t, net) %>% mutate(league = factor(league, c("NECBL 2026", "NCAA D1 2026")))
share_below <- mean(d1t$ISO > max(net$ISO))
set.seed(42)
p2 <- ggplot(both, aes(ISO, league)) +
  geom_jitter(data = filter(both, league == "NCAA D1 2026"), height = 0.18, width = 0, size = 2.2,
              colour = INK, alpha = 0.35, shape = 16) +
  geom_point(data = filter(both, league == "NECBL 2026"), size = 4.4, colour = SEAM, shape = 16) +
  geom_vline(xintercept = max(net$ISO), colour = MUTED, linetype = "22", linewidth = 0.4) +
  annotate("text", x = max(net$ISO), y = 2.45, hjust = -0.04, size = 4.2, colour = MUTED,
           label = sprintf("Best NECBL team: %s", sub("^0", "", number(max(net$ISO), .001)))) +
  scale_x_continuous(limits = c(0, NA), expand = expansion(mult = c(0, 0.04)),
                     labels = function(x) sub("^0", "", number(x, .001))) +
  labs(x = "Team isolated power (ISO)", y = NULL) + theme_scout() +
  theme(axis.text.y = element_text(colour = INK, size = 13), panel.grid.major.y = element_blank())
save_chart(p2, "wood_vs_metal_team_iso",
  headline = sprintf("%s%% of D1 offenses out-slugged the most powerful NECBL lineup", round(100 * share_below)),
  subtitle = sprintf("Team ISO, 2026. Each dot is a team: %d D1 teams with 1,000+ PA, 13 NECBL teams.", nrow(d1t)),
  alt = sprintf("Strip plot of team isolated power. NECBL teams range from %s to %s; D1 teams range from %s to %s, with a median of %s.",
                number(min(net$ISO), .001), number(max(net$ISO), .001), number(min(d1t$ISO), .001),
                number(max(d1t$ISO), .001), number(median(d1t$ISO), .001)),
  source = paste(SRC_NECBL, "and", SRC_D1),
  table = both %>% group_by(league) %>% summarise(teams = n(), min_ISO = min(ISO), median_ISO = median(ISO), max_ISO = max(ISO)) %>%
    mutate(across(where(is.double), ~ round(.x, 3))),
  w = 8, h = 3.4, project = "wood-vs-metal")

write_findings("wood_vs_metal", list(
  necbl = as.list(rne), d1_2026 = as.list(r26), d1_2025 = as.list(lg %>% filter(group == "NCAA D1 2025")),
  necbl_2021_2025_r_pa = ref$r_pa, necbl_2021_2025_woba = ref$wOBA,
  ratio = list(ISO = ratio("ISO"), HR_pct = ratio("HR_pct"), K_pct = ratio("K_pct"), BB_pct = ratio("BB_pct"),
               BABIP = ratio("BABIP"), R_per_G = ratio("R_per_G")),
  share_d1_teams_above_best_necbl_iso = share_below, d1_teams_1000pa = nrow(d1t)))
message("wood vs metal done")
