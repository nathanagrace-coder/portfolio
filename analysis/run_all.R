# Rebuild every dataset, chart and check. Run from the analysis/ folder:
#   Rscript run_all.R
Sys.setenv(ANALYSIS_ROOT = normalizePath("."))
scripts <- c("01_aggregate_d1", "02_aggregate_necbl", "03_wood_vs_metal", "04_run_environment",
             "05_park_factors", "06_pythagorean", "07_conference_strength", "08_validate")
for (s in scripts) {
  message("\n== ", s)
  status <- system2(file.path(R.home("bin"), "Rscript"), file.path("R", paste0(s, ".R")))
  if (status != 0) stop(s, " failed")
}
