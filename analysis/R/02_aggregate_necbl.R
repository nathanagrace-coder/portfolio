# NECBL: aggregate the 2026 tracked-game tables to team and league level.
# Inputs (read in place, never copied):
#   processed/pa_level_2026.rds     plate appearances -> summed to batting TEAM per season
#   processed/pitch_level_2026.rds  pitch rows -> RunsScored summed per game half (final scores)
#   reference/necbl_woba_constants.csv   league constants pooled 2021-2025 (league-level already)
#   reference/park_factors_21_25.csv     team park factors pooled 2021-2025 (team-level already)
# Outputs: data/necbl_team_season.csv, data/necbl_games.csv, data/necbl_league_season.csv,
#          data/necbl_reference_2021_2025.csv

source("R/00_setup.R")
P <- file.path(NECBL_ROOT, "processed")

pa <- readRDS(file.path(P, "pa_level_2026.rds"))
team_names <- bind_rows(
  pa %>% distinct(code = BatterTeam_std, name = BatterTeam_name),
  pa %>% distinct(code = PitcherTeam_std, name = PitcherTeam_name)) %>% distinct(code, .keep_all = TRUE)

bat <- pa %>%
  group_by(team = BatterTeam_std) %>%
  summarise(PA = sum(PA), AB = sum(AB), H = sum(H), `2B` = sum(Doubles), `3B` = sum(Triples),
            HR = sum(HR), BB = sum(BB), K = sum(SO), HBP = sum(HBP), SF = sum(SF), SH = sum(SH),
            .groups = "drop")
rm(pa)  # player-level rows discarded

pl <- readRDS(file.path(P, "pitch_level_2026.rds"))
halves <- pl %>%
  group_by(GameUID, home = HomeTeam_std, away = AwayTeam_std, bat = BatterTeam_std) %>%
  summarise(runs = sum(RunsScored, na.rm = TRUE), innings = n_distinct(Inning),
            max_inning = max(Inning), .groups = "drop")
rm(pl)

gl <- readRDS(file.path(P, "game_log_2026.rds")) %>% distinct(GameUID, Date)
games <- halves %>%
  group_by(GameUID, home, away) %>%
  summarise(home_r = sum(runs[bat == home]), away_r = sum(runs[bat == away]),
            innings = max(max_inning), sides = n_distinct(bat), .groups = "drop") %>%
  left_join(gl, by = "GameUID") %>%
  mutate(complete = sides == 2 & innings >= 7) %>%
  select(date = Date, home, away, home_r, away_r, innings, complete)

long <- bind_rows(
  games %>% filter(complete) %>% transmute(team = home, opp = away, home = TRUE,  rs = home_r, ra = away_r),
  games %>% filter(complete) %>% transmute(team = away, opp = home, home = FALSE, rs = away_r, ra = home_r))

rec <- long %>% group_by(team) %>% summarise(
  G = n(), W = sum(rs > ra), L = sum(rs < ra), Ties = sum(rs == ra), R = sum(rs), RA = sum(ra),
  home_G = sum(home), home_RS = sum(rs[home]), home_RA = sum(ra[home]),
  road_G = sum(!home), road_RS = sum(rs[!home]), road_RA = sum(ra[!home]), .groups = "drop")

team <- bat %>% left_join(rec, by = "team") %>% left_join(team_names, by = c("team" = "code")) %>%
  mutate(season = 2026, league = "NECBL", .before = 1) %>% add_rates() %>%
  mutate(R_per_PA = R / PA)  # R and PA both come from the same tracked games
assert_no_player_cols(team, "necbl_team_season")
write_csv(team, file.path(DATA_DIR, "necbl_team_season.csv"))
write_csv(games %>% left_join(team_names, by = c("home" = "code")) %>% rename(home_name = name) %>%
            left_join(team_names, by = c("away" = "code")) %>% rename(away_name = name),
          file.path(DATA_DIR, "necbl_games.csv"))
write_csv(long, file.path(DATA_DIR, "necbl_team_games.csv"))

league <- team %>% summarise(
  league = "NECBL", season = 2026, teams = n(),
  across(c(PA, AB, H, `2B`, `3B`, HR, BB, K, HBP, SF, G, R, RA), ~ sum(.x, na.rm = TRUE))) %>%
  add_rates() %>% mutate(R_per_G = R / G, R_per_PA = R / PA,
                         games = nrow(filter(games, complete)), games_all = nrow(games))
write_csv(league, file.path(DATA_DIR, "necbl_league_season.csv"))

ref <- read_csv(file.path(NECBL_ROOT, "reference", "necbl_woba_constants.csv"), show_col_types = FALSE)
pf  <- read_csv(file.path(NECBL_ROOT, "reference", "park_factors_21_25.csv"), show_col_types = FALSE)
write_csv(ref, file.path(DATA_DIR, "necbl_reference_2021_2025.csv"))
write_csv(pf %>% select(team = team_std, park_factor_2021_2025 = park_factor) %>% distinct(team, .keep_all = TRUE),
          file.path(DATA_DIR, "necbl_park_factors_2021_2025.csv"))

message("NECBL: ", nrow(team), " teams; ", sum(games$complete), " complete games of ", nrow(games))
