# Shelved: league analysis case studies

These five case studies (wood vs. metal, run environment, park factors, Pythagorean wins,
conference strength) are off the live site for now, to be expanded later. Astro skips any
folder in `src/pages` whose name starts with `_`, so nothing here is built or published.

To bring them back:
1. Rename this folder to `analysis`.
2. Restore the build step in `site/package.json`: `"build": "npm run sync && astro build"`
   (the sync copies charts and CSVs from `analysis/output` into `public/data`).
3. Add `{ href: 'analysis/', label: 'League analysis' }` back to the nav in `src/layouts/Base.astro`.
