# League analysis (R)

Reproducible R code behind every chart on the site's **League analysis** pages.
Everything here works at **league, conference or team level**. No individual player
data is stored in this folder, written to disk, or shown in any chart, caption or file.

## Projects and outputs

| Script | Project | Charts (`output/charts/`) |
|---|---|---|
| `R/01_aggregate_d1.R` | NCAA D1 aggregation | → `data/d1_*.csv` |
| `R/02_aggregate_necbl.R` | NECBL aggregation | → `data/necbl_*.csv` |
| `R/03_wood_vs_metal.R` | 1. Wood vs. metal | `wood_vs_metal_rates`, `wood_vs_metal_team_iso` |
| `R/04_run_environment.R` | 2. Run environment | `run_env_conference`, `run_env_league` |
| `R/05_park_factors.R` | 3. Park factors | `park_factors_necbl`, `park_factors_d1_stability` |
| `R/06_pythagorean.R` | 4. Pythagorean wins | `pythag_d1` (+ `output/interactive/pythag_d1.html`), `pythag_necbl`, `pythag_luck_repeat` |
| `R/07_conference_strength.R` | 5. Conference strength | `conference_strength`, `conference_kbb` |
| `R/08_validate.R` | Validation + privacy scan | → `output/validation.json` |

Each chart is written three ways:
- `<name>_full.svg`: standalone, with headline, subtitle and source caption
- `<name>.svg`: site version, with the palette mapped to CSS variables for light/dark mode
- `<name>.json`: headline, alt text, source and date

Its data table goes to `output/tables/<name>.csv`. Key numbers for the site copy are in `output/findings_*.json`.

## Reproduce

Requirements: R ≥ 4.3 with `tidyverse`, `svglite`, `ggrepel`, `plotly`, `htmlwidgets` and `jsonlite`.

```sh
cd analysis
Rscript run_all.R          # aggregates, all charts, then validation (fails on any problem)
cd ../site && npm run build   # copies outputs into the site and builds it
```

The aggregation scripts read source exports **in place**, outside this repository. Point them at
your copies with environment variables:

```sh
D1_SOURCE_ROOT=/path/to/d1/data  NECBL_SOURCE_ROOT=/path/to/necbl/data  Rscript run_all.R
```

Without the source exports you can still rebuild every chart: delete `R/01_*` and `R/02_*` from
`run_all.R`, and scripts 03–08 run from the committed aggregates in `data/`.
(The privacy scan in 08 needs the sources, to compare their name lists against the repo.)

## Data sources (accessed 2026-12-22)

| League | Source | Level kept |
|---|---|---|
| NCAA D1, 2025–2026 | TruMedia season batting/pitching totals (summed to team), TruMedia game list (teams, conferences), TrackMan-derived play-by-play (final scores) | team-season, conference-season, league-season, team-game scores |
| NECBL 2026 | TrackMan plate-appearance and pitch tables from 247 tracked games (summed to team; 230 complete games used) | team-season, league-season, game scores |
| NECBL 2021–2025 | League constants (pooled runs per PA, wOBA) and team park-factor table from the league database | league / team (as supplied) |

These are licensed data products accessed through the author's work. Only derived aggregates are
published. Confirm vendor and team permission before making the repository public.

## Privacy rules enforced in code
- Player-level rows are summed to team in the same step that reads them and are never written.
- `assert_no_player_cols()` refuses to write any table with player, batter, pitcher, catcher, ID or name columns.
- `08_validate.R` loads every player name from the sources (in memory only) and scans every text file in the repository. Any match fails the build.

## Method notes and limits
- Rates come from summed counts (e.g. BABIP = (H − HR) / (AB − K − HR + SF)), never from averaged rates.
- TrackMan tables record no sacrifice flies, so NECBL BABIP omits SF.
- D1 game scores cover about 80% of D1 runs allowed (games with play-by-play). Records and park factors use those games; RA9 uses official totals.
- 138 D1 games (about 1%) ended tied in the play-by-play, which almost never happens in D1. Their play-by-play likely misses runs (often a walk-off), so they are excluded from every game-based result.
- Park factors: home/road runs per game, 90% bootstrap intervals (2,000 resamples), empirical-Bayes shrinkage toward 1.00.
- Pythagorean exponent 1.83 (fitted values: D1 1.80, NECBL 1.77).
