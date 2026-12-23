# NCAA Division I: aggregate source exports to team-, conference- and league-season.
# Inputs (read in place, never copied):
#   reference/trumedia_games_<yr>.csv          game list with home/away team + conference
#   raw/trumedia/<yr>/PlayerTotals_batting_all_*.csv / _pitching_all_*.csv
#        -> summed to TEAM immediately; no player rows are kept in memory past this step
#   derived/pbp_<yr>.rds                       play-by-play -> final score per game
# Outputs: data/d1_team_season.csv, data/d1_games.csv (team-vs-team scores),
#          data/d1_conference_season.csv, data/d1_league_season.csv

source("R/00_setup.R")
SEASONS <- c(2025, 2026)

latest <- function(pattern) { f <- Sys.glob(pattern); f[which.max(file.mtime(f))] }

d1_one_season <- function(yr) {
  games <- read_csv(file.path(D1_ROOT, "reference", paste0("trumedia_games_", yr, ".csv")),
                    col_types = cols(.default = "c"))
  # Each team's conference = the label it carries most often that season
  team_conf <- bind_rows(
    games %>% transmute(team_id = homeTeamId, team = homeTeamName, conf = homeConference),
    games %>% transmute(team_id = awayTeamId, team = awayTeamName, conf = awayConference)) %>%
    count(team_id, team, conf) %>% group_by(team_id) %>%
    slice_max(n, n = 1, with_ties = FALSE) %>% ungroup() %>% select(-n)

  # ---- batting totals -> team (player rows dropped right here)
  bat <- read_csv(latest(file.path(D1_ROOT, "raw/trumedia", yr, "PlayerTotals_batting_all_*.csv")),
                  show_col_types = FALSE) %>%
    transmute(team_id = as.character(mostRecentTeamId), PA, AB, H, `2B`, `3B`, HR, BB, K, HBP, SF, IBB) %>%
    group_by(team_id) %>% summarise(across(everything(), ~ sum(.x, na.rm = TRUE)), .groups = "drop")

  pit <- read_csv(latest(file.path(D1_ROOT, "raw/trumedia", yr, "PlayerTotals_pitching_all_*.csv")),
                  show_col_types = FALSE) %>%
    transmute(team_id = as.character(mostRecentTeamId), outs = ip_to_outs(IP),
              p_H = H, p_R = R, p_ER = ER, p_BB = BB, p_K = K, p_BF = BF, p_HR = HR, p_HBP = HBP) %>%
    group_by(team_id) %>% summarise(across(everything(), ~ sum(.x, na.rm = TRUE)), .groups = "drop")

  # ---- final scores from play-by-play (top half = away batting)
  pbp <- readRDS(file.path(D1_ROOT, "derived", paste0("pbp_", yr, ".rds")))
  scores <- pbp %>% filter(counts_in_stats %in% c(TRUE, 1)) %>%
    group_by(game_id) %>%
    summarise(away_r = sum(runs_on_play[half == "top"], na.rm = TRUE),
              home_r = sum(runs_on_play[half == "bottom"], na.rm = TRUE),
              innings = max(inning), sched = first(scheduled_innings), .groups = "drop") %>%
    mutate(game_id = as.character(game_id))
  rm(pbp)

  g <- games %>% select(game_id = gameId, date = gameDate, home_id = homeTeamId, home = homeTeamName,
                        home_conf = homeConference, away_id = awayTeamId, away = awayTeamName,
                        away_conf = awayConference) %>%
    distinct(game_id, .keep_all = TRUE) %>%
    inner_join(scores, by = "game_id") %>%
    # D1 games almost never end tied; a tied final here means the play-by-play missed runs
    # (usually a walk-off). Drop them rather than guess the score.
    filter(home_r != away_r) %>%
    mutate(season = yr,
           home_d1 = str_starts(home_conf, "D1 "), away_d1 = str_starts(away_conf, "D1 "),
           neutral_suspect = FALSE)

  long <- bind_rows(
    g %>% transmute(season, game_id, team_id = home_id, opp_id = away_id, opp_d1 = away_d1,
                    conf = home_conf, opp_conf = away_conf, home = TRUE, rs = home_r, ra = away_r),
    g %>% transmute(season, game_id, team_id = away_id, opp_id = home_id, opp_d1 = home_d1,
                    conf = away_conf, opp_conf = home_conf, home = FALSE, rs = away_r, ra = home_r))

  rec <- long %>% group_by(team_id) %>% summarise(
    G = n(), W = sum(rs > ra), L = sum(rs < ra), Ties = sum(rs == ra), R = sum(rs), RA = sum(ra),
    home_G = sum(home), home_RS = sum(rs[home]), home_RA = sum(ra[home]),
    road_G = sum(!home), road_RS = sum(rs[!home]), road_RA = sum(ra[!home]), .groups = "drop")

  team <- team_conf %>% filter(str_starts(conf, "D1 ")) %>%
    left_join(bat, by = "team_id") %>% left_join(pit, by = "team_id") %>% left_join(rec, by = "team_id") %>%
    mutate(season = yr, conf = str_remove(conf, "^D1 "), .before = 1)

  list(team = team, games = g, long = long)
}

res <- map(SEASONS, d1_one_season)
team  <- map_dfr(res, "team")
games <- map_dfr(res, "games")
long  <- map_dfr(res, "long") %>% mutate(conf = str_remove(conf, "^D1 "), opp_conf = str_remove(opp_conf, "^D1 "))

team_out <- team %>% select(-team_id) %>% add_rates()
assert_no_player_cols(team_out, "d1_team_season")
write_csv(team_out, file.path(DATA_DIR, "d1_team_season.csv"))

games_out <- games %>% select(season, date, home, home_conf, away, away_conf, home_r, away_r, innings, sched)
assert_no_player_cols(games_out, "d1_games")
write_csv(games_out, file.path(DATA_DIR, "d1_games.csv"))

# Team-game rows (team vs opponent) for D1 teams: used for conference strength + park factors
write_csv(long %>%
            left_join(team %>% distinct(season, team_id, team), by = c("season", "team_id")) %>%
            left_join(team %>% distinct(season, opp_id = team_id, opp = team), by = c("season", "opp_id")) %>%
            filter(!is.na(team)) %>% select(season, team, conf, opp, opp_conf, opp_d1, home, rs, ra),
          file.path(DATA_DIR, "d1_team_games.csv"))

sum_cols <- c("PA","AB","H","2B","3B","HR","BB","K","HBP","SF","outs","p_R","p_ER","p_BB","p_K","p_BF","p_HR","p_HBP","G","R","RA")
conf <- team %>% group_by(season, conf) %>%
  summarise(teams = n(), across(all_of(sum_cols), ~ sum(.x, na.rm = TRUE)), .groups = "drop") %>% add_rates() %>%
  mutate(R_per_G = R / G, RA9 = 27 * p_R / outs)
write_csv(conf, file.path(DATA_DIR, "d1_conference_season.csv"))

league <- team %>% group_by(season) %>%
  summarise(teams = n(), across(all_of(sum_cols), ~ sum(.x, na.rm = TRUE)), .groups = "drop") %>% add_rates() %>%
  mutate(league = "NCAA D1", R_per_G = R / G, RA9 = 27 * p_R / outs, .before = 1)
write_csv(league, file.path(DATA_DIR, "d1_league_season.csv"))

message("D1: ", nrow(team_out), " team-seasons; ", nrow(games_out), " games with scores")
