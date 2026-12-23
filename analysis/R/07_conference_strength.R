# Project 5: D1 conference strength - non-conference results (the only games that compare
# conferences directly), plus each conference's league-level offense and pitching.
source("R/00_setup.R")

tg <- read_csv(file.path(DATA_DIR, "d1_team_games.csv"), show_col_types = FALSE)
nc <- tg %>% filter(opp_d1, conf != opp_conf, conf != "Independent")   # vs other D1 conferences

wilson <- function(w, n, z = 1.645) {
  p <- w / n; c <- p + z^2 / (2 * n); h <- z * sqrt(p * (1 - p) / n + z^2 / (4 * n^2)); d <- 1 + z^2 / n
  c(lo = (c - h) / d, hi = (c + h) / d)
}
cs <- nc %>% group_by(conf) %>% summarise(
  games = n(), W = sum(rs > ra), L = sum(rs < ra), rd_pg = mean(rs - ra), rd_se = sd(rs - ra) / sqrt(n()),
  .groups = "drop") %>%
  mutate(wpct = W / (W + L), wlo = map2_dbl(W, W + L, ~ wilson(.x, .y)[1]), whi = map2_dbl(W, W + L, ~ wilson(.x, .y)[2]),
         rd_lo = rd_pg - 1.645 * rd_se, rd_hi = rd_pg + 1.645 * rd_se,
         short = short_conf(conf),
         short = reorder(short, rd_pg))

p <- ggplot(cs, aes(y = short)) +
  geom_vline(xintercept = 0, colour = MUTED, linewidth = 0.4) +
  geom_segment(aes(x = rd_lo, xend = rd_hi, yend = short), colour = FAINT, linewidth = 2, lineend = "round") +
  geom_point(aes(x = rd_pg, colour = ifelse(rd_lo > 0, SEAM, INK)), size = 2.8) +
  scale_colour_identity() +
  labs(x = "Run differential per non-conference game vs other D1 conferences (90% interval)", y = NULL) +
  theme_scout(14) + theme(panel.grid.major.y = element_blank(), axis.text.y = element_text(colour = INK, size = 11.5),
                          axis.title.x = element_text(size = 9.5))
clear_pos <- sum(cs$rd_lo > 0); clear_neg <- sum(cs$rd_hi < 0)
topc <- cs %>% slice_max(rd_pg, n = 1)
save_chart(p, "conference_strength",
  headline = sprintf("Against other conferences, the %s outscored opponents by %.1f runs a game; %d conferences were clearly above zero, %d clearly below",
                     topc$conf, topc$rd_pg, clear_pos, clear_neg),
  subtitle = "D1 non-conference games, 2025–26 combined. Red dots: the whole 90% interval is above zero.",
  alt = sprintf("Dot-and-interval chart of %d Division I conferences ranked by run differential per non-conference game, from %.1f to %+.1f. %d conferences have intervals entirely above zero and %d entirely below.",
                nrow(cs), min(cs$rd_pg), max(cs$rd_pg), clear_pos, clear_neg),
  source = SRC_D1,
  table = cs %>% arrange(desc(rd_pg)) %>% transmute(conference = conf, games, W, L, win_pct = round(wpct, 3),
            win_lo90 = round(wlo, 3), win_hi90 = round(whi, 3), run_diff_per_game = round(rd_pg, 2),
            rd_lo90 = round(rd_lo, 2), rd_hi90 = round(rd_hi, 2)),
  w = 8, h = 8.2, project = "conference-strength")

# Offense vs pitching by conference (league-level totals, both seasons combined)
cf <- read_csv(file.path(DATA_DIR, "d1_conference_season.csv"), show_col_types = FALSE) %>% filter(conf != "Independent") %>%
  group_by(conf) %>% summarise(across(c(PA, AB, H, `2B`, `3B`, HR, BB, K, HBP, SF, outs, p_R, p_K, p_BB, p_BF), sum), .groups = "drop") %>%
  add_rates() %>% mutate(OPS = OBP + SLG, RA9 = 27 * p_R / outs, K_BB_pitch = (p_K - p_BB) / p_BF) %>%
  left_join(cs %>% select(conf, rd_pg, short), by = "conf")
r_ops <- cor(cf$OPS, cf$rd_pg); r_kbb <- cor(cf$K_BB_pitch, cf$rd_pg)
p2 <- ggplot(cf, aes(K_BB_pitch, rd_pg)) +
  geom_hline(yintercept = 0, colour = MUTED, linewidth = 0.4) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE, colour = FAINT, linewidth = 0.8) +
  geom_point(colour = INK, size = 2.6) +
  ggrepel::geom_text_repel(aes(label = short), size = 3.6, colour = MUTED, seed = 7, max.overlaps = 12,
                           segment.colour = GRID, min.segment.length = 0.2) +
  scale_x_continuous(labels = percent_format(accuracy = 1)) +
  labs(x = "Conference pitchers' strikeout-minus-walk rate (K–BB%), all games", y = "Non-conference run differential per game") +
  theme_scout(14)
save_chart(p2, "conference_kbb",
  headline = sprintf("Conferences whose pitchers miss bats win the cross-conference games (r = %.2f); offensive OPS tracks less (r = %.2f)",
                     r_kbb, r_ops),
  subtitle = "Each dot is a D1 conference, 2025–26 combined. Pitching K–BB% uses all games; run differential uses non-conference games only.",
  alt = sprintf("Scatter plot of %d conferences: pitchers' K minus BB rate against non-conference run differential per game. Correlation %.2f; the correlation for team OPS is %.2f.", nrow(cf), r_kbb, r_ops),
  source = SRC_D1,
  table = cf %>% arrange(desc(rd_pg)) %>% transmute(conference = conf, PA, OPS = round(OPS, 3), K_pct = round(K_pct, 3),
            BB_pct = round(BB_pct, 3), ISO = round(ISO, 3), RA9 = round(RA9, 2), pitch_K_BB = round(K_BB_pitch, 3),
            nonconf_rd_pg = round(rd_pg, 2)),
  w = 8, h = 6.2, project = "conference-strength")

write_findings("conference_strength", list(
  conferences = nrow(cs), nonconf_games = sum(cs$games), min_games = min(cs$games),
  top = cs %>% slice_max(rd_pg, n = 3) %>% transmute(conf, rd_pg, wpct, games),
  bottom = cs %>% slice_min(rd_pg, n = 3) %>% transmute(conf, rd_pg, wpct, games),
  clear_pos = clear_pos, clear_neg = clear_neg, r_kbb = r_kbb, r_ops = r_ops))
message("conference strength done")
