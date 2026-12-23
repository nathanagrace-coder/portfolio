# Project 4: Pythagorean expected wins vs actual wins, and whether "luck" repeats.
source("R/00_setup.R")
EXP <- 1.83
MIN_G <- 30

pyth <- function(r, ra, x = EXP) r^x / (r^x + ra^x)

d1 <- read_csv(file.path(DATA_DIR, "d1_team_season.csv"), show_col_types = FALSE) %>%
  filter(G >= MIN_G) %>% mutate(league = "NCAA D1")
ne <- read_csv(file.path(DATA_DIR, "necbl_team_season.csv"), show_col_types = FALSE) %>%
  mutate(league = "NECBL", team = name)
all <- bind_rows(d1 %>% select(league, season, team, conf, G, W, L, Ties, R, RA),
                 ne %>% select(league, season, team, G, W, L, Ties, R, RA)) %>%
  mutate(dec = W + L, wpct = W / dec, exp_wpct = pyth(R, RA), exp_W = exp_wpct * dec, luck = W - exp_W)

# Fit the exponent by least squares on win% (each league separately)
fit_x <- function(d) optimize(function(x) sum((d$wpct - pyth(d$R, d$RA, x))^2), c(1, 3))$minimum
x_d1 <- fit_x(filter(all, league == "NCAA D1")); x_ne <- fit_x(filter(all, league == "NECBL"))
rmse <- all %>% group_by(league) %>% summarise(rmse_wins = sqrt(mean(luck^2)), teams = n(),
                                               sd_luck = sd(luck), max_luck = max(luck), min_luck = min(luck))

# Chart 1: actual vs expected wins, D1 team-seasons (context) + NECBL teams (labelled)
d1p <- filter(all, league == "NCAA D1"); nep <- filter(all, league == "NECBL")
p <- ggplot(d1p, aes(exp_W, W)) +
  geom_abline(slope = 1, intercept = 0, colour = MUTED, linetype = "22", linewidth = 0.4) +
  geom_point(colour = INK, alpha = 0.3, size = 1.9, shape = 16) +
  annotate("text", x = 4, y = 44, hjust = 0, size = 4.2, colour = MUTED, label = "Above the line: won more\nthan runs predicted") +
  annotate("text", x = 40, y = 6, hjust = 1, size = 4.2, colour = MUTED, label = "Below: won fewer") +
  scale_x_continuous(limits = c(0, NA), expand = expansion(mult = c(0, 0.03))) +
  scale_y_continuous(limits = c(0, NA), expand = expansion(mult = c(0, 0.03))) +
  coord_equal() + labs(x = "Expected wins (runs scored and allowed, exponent 1.83)", y = "Actual wins") + theme_scout()
r1 <- rmse %>% filter(league == "NCAA D1")
save_chart(p, "pythag_d1",
  headline = sprintf("Runs scored and allowed explain D1 records to within about %.1f wins per team", r1$rmse_wins),
  subtitle = sprintf("%d D1 team-seasons (2025–26) with %d+ tracked games. Dashed line = record matches run differential.", r1$teams, MIN_G),
  alt = sprintf("Scatter plot of %d D1 team-seasons, expected wins on the x axis and actual wins on the y axis. Points hug the diagonal; root-mean-square miss is %.1f wins; the luckiest team-season won %.1f more than expected and the unluckiest %.1f fewer.",
                r1$teams, r1$rmse_wins, r1$max_luck, abs(r1$min_luck)),
  source = SRC_D1, w = 6.5, h = 6.2, project = "pythagorean",
  table = d1p %>% transmute(season, team, conf, G, W, L, R, RA, exp_W = round(exp_W, 1), luck = round(luck, 1)) %>% arrange(desc(luck)),
  interactive = "pythag_d1.html")

p_ne <- ggplot(nep, aes(exp_W, W)) +
  geom_abline(slope = 1, intercept = 0, colour = MUTED, linetype = "22", linewidth = 0.4) +
  geom_point(colour = SEAM, size = 4.0) +
  ggrepel::geom_text_repel(aes(label = team), size = 4.1, colour = INK, seed = 3, min.segment.length = 0.3,
                           segment.colour = FAINT, box.padding = 0.35) +
  scale_x_continuous(limits = c(0, 30), expand = expansion(mult = c(0, 0.02))) +
  scale_y_continuous(limits = c(0, 30), expand = expansion(mult = c(0, 0.02))) +
  coord_equal() + labs(x = "Expected wins (exponent 1.83)", y = "Actual wins") + theme_scout()
top <- nep %>% slice_max(luck, n = 1); bot <- nep %>% slice_min(luck, n = 1)
save_chart(p_ne, "pythag_necbl",
  headline = sprintf("%s won %.1f more games than their run differential predicted; %s won %.1f fewer",
                     top$team, top$luck, bot$team, abs(bot$luck)),
  subtitle = "NECBL 2026, tracked games only (31–41 per team). Ties excluded from the win totals.",
  alt = paste0("Scatter plot of 13 NECBL teams, expected against actual wins, each labelled. ",
               paste(sprintf("%s %d actual, %.1f expected", nep$team, nep$W, nep$exp_W), collapse = "; "), "."),
  source = SRC_NECBL, w = 6.5, h = 6.2, project = "pythagorean",
  table = nep %>% transmute(team, G, W, L, Ties, R, RA, exp_W = round(exp_W, 1), luck = round(luck, 1)) %>% arrange(desc(luck)))

# Chart 2: does luck repeat? D1 teams in both seasons
both <- d1p %>% select(season, team, wpct, exp_wpct, luck, dec) %>%
  mutate(luck_rate = luck / dec) %>%
  pivot_wider(names_from = season, values_from = c(wpct, exp_wpct, luck, luck_rate, dec)) %>% drop_na()
r_luck <- cor(both$luck_rate_2025, both$luck_rate_2026)
r_act  <- cor(both$wpct_2025, both$wpct_2026)
r_exp  <- cor(both$exp_wpct_2025, both$wpct_2026)
cmp <- tibble(predictor = c("2025 \"luck\" (wins above expected, per game)", "2025 actual win%", "2025 Pythagorean win%"),
              target = c("2026 \"luck\"", "2026 actual win%", "2026 actual win%"),
              r = c(r_luck, r_act, r_exp)) %>% mutate(predictor = factor(predictor, rev(predictor)))
p3 <- ggplot(cmp, aes(r, predictor)) +
  geom_col(aes(fill = ifelse(grepl("luck", predictor), FAINT, INK)), width = 0.55) +
  geom_text(aes(label = sprintf("r = %.2f", r)), hjust = -0.12, size = 4.5, colour = INK) +
  scale_fill_identity() +
  scale_x_continuous(limits = c(min(0, min(cmp$r)), 1), expand = expansion(mult = c(0, 0.02))) +
  labs(x = sprintf("Correlation with the following season (%d D1 teams in both years)", nrow(both)), y = NULL) +
  theme_scout() + theme(panel.grid.major.y = element_blank(), axis.text.y = element_text(colour = INK, size = 12.5))
save_chart(p3, "pythag_luck_repeat",
  headline = sprintf("Beating your run differential didn't carry over (r = %.2f); run differential predicted next year slightly better than record (%.2f vs %.2f)", r_luck, r_exp, r_act),
  subtitle = "How well each 2025 measure lines up with 2026. Bars start at zero.",
  alt = sprintf("Bar chart of correlations for %d D1 teams. 2025 luck vs 2026 luck: %.2f. 2025 actual win%% vs 2026 win%%: %.2f. 2025 Pythagorean win%% vs 2026 win%%: %.2f.",
                nrow(both), r_luck, r_act, r_exp),
  source = SRC_D1, table = cmp %>% mutate(r = round(r, 3)), w = 8, h = 3, project = "pythagorean")

# Interactive version (plotly) - D1 scatter with team hover
pl <- plotly::plot_ly(d1p, x = ~exp_W, y = ~W, type = "scatter", mode = "markers",
                      text = ~sprintf("%s (%d)<br>%s<br>%d–%d, expected %.1f wins", team, season, conf, W, L, exp_W),
                      hoverinfo = "text", marker = list(color = INK, opacity = 0.45, size = 7)) %>%
  plotly::add_lines(x = c(0, 55), y = c(0, 55), inherit = FALSE, line = list(color = MUTED, dash = "dash", width = 1),
                    hoverinfo = "skip", showlegend = FALSE) %>%
  plotly::layout(xaxis = list(title = "Expected wins", rangemode = "tozero"), yaxis = list(title = "Actual wins", rangemode = "tozero"),
                 font = list(family = "Source Sans 3, Arial, sans-serif", color = INK), showlegend = FALSE,
                 title = list(text = "D1 actual vs expected wins, 2025–26 (hover for team)", x = 0)) %>%
  plotly::config(displaylogo = FALSE)
htmlwidgets::saveWidget(pl, file.path(normalizePath(INTER_DIR), "pythag_d1.html"), selfcontained = FALSE,
                        libdir = "lib", title = "D1 Pythagorean wins – interactive")

write_findings("pythagorean", list(
  exponent_used = EXP, exponent_fit_d1 = x_d1, exponent_fit_necbl = x_ne, min_games = MIN_G,
  rmse = rmse, d1_teams_both = nrow(both), r_luck = r_luck, r_actual = r_act, r_pythag = r_exp,
  necbl_luckiest = list(team = top$team, luck = top$luck, W = top$W, L = top$L, exp_W = top$exp_W),
  necbl_unluckiest = list(team = bot$team, luck = bot$luck, W = bot$W, L = bot$L, exp_W = bot$exp_W),
  d1_luckiest = d1p %>% slice_max(luck, n = 1) %>% select(season, team, W, L, exp_W, luck),
  d1_unluckiest = d1p %>% slice_min(luck, n = 1) %>% select(season, team, W, L, exp_W, luck)))
message("pythagorean done")
