# Nathan Grace: portfolio

**Live:** https://nategrace.com — GitHub Pages (repo nathanagrace-coder/portfolio, Actions deploy on every push to main), custom domain set in repo Settings → Pages. DNS is at GoDaddy: A records for @ → 185.199.108.153, 185.199.109.153, 185.199.110.153, 185.199.111.153 and a CNAME for www → nathanagrace-coder.github.io.

A static portfolio site (Astro) plus an R analysis pipeline. The five league-analysis case studies are
shelved (not built) for now; see site/src/pages/_shelved-analysis/README.md to bring them back.

```
portfolio/
  analysis/   R pipeline: aggregates, charts, validation (see analysis/README.md)
  site/       Astro site (pages, components, styles; DESIGN.md has the design system)
  .github/workflows/deploy.yml   builds site/ and deploys to GitHub Pages
```

## Local development

```sh
cd analysis && Rscript run_all.R     # only when the data or charts change
cd ../site && npm install && npm run dev
```

`npm run build` builds `site/dist/`. (`npm run sync` copies `analysis/output/` into the site; it is only needed once the case studies are un-shelved.)
`npm run og` regenerates the social preview image and the phone-free résumé PDF (needs Chrome).

## Go live on GitHub Pages (step by step)

1. **Create the repository.** On GitHub, make a new **public** repository named `portfolio` under `nathanagrace-coder`. Don't add a README.
   Public is required for GitHub Pages on a free plan. Read "Before you publish" below first.
2. **Push this folder.** From `C:\Users\natha\Desktop\portfolio`:
   ```sh
   git init -b main
   git add .
   git commit -m "Portfolio site and league analysis"
   git remote add origin https://github.com/nathanagrace-coder/portfolio.git
   git push -u origin main
   ```
3. **Turn on Pages.** In the repo, go to **Settings → Pages → Build and deployment → Source** and choose **GitHub Actions**.
4. **Watch the deploy.** The **Actions** tab runs "Deploy site to GitHub Pages" on every push to `main`. When it turns green, the site is live at
   `https://nathanagrace-coder.github.io/portfolio/`.
5. **Tell Google and Bing.** Add the site in Google Search Console and Bing Webmaster Tools, then submit
   `https://nathanagrace-coder.github.io/portfolio/sitemap-index.xml`.

## Connect a custom domain later

1. Buy the domain (for example `nathangrace.com`) from any registrar.
2. In the repo, go to **Settings → Secrets and variables → Actions → Variables** and add:
   - `SITE_URL` = `https://nathangrace.com`
   - `BASE_PATH` = `/`
3. Add a file `site/public/CNAME` containing just `nathangrace.com`.
4. In `site/public/robots.txt`, change the `Sitemap:` line to `https://nathangrace.com/sitemap-index.xml`.
5. At the registrar, add DNS records:
   - apex `nathangrace.com`: four **A** records to `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`
   - `www`: a **CNAME** to `nathanagrace-coder.github.io`
6. In **Settings → Pages**, enter the custom domain, wait for the DNS check, then tick **Enforce HTTPS**.
7. Push any commit (or re-run the workflow) so the site rebuilds with the new URL, then update Search Console.

## Before you publish
- Fill or remove every `[ADD: …]` placeholder (`grep -rn "\[ADD" site/src`).
- The analysis uses aggregates derived from TruMedia and TrackMan data reached through team work, published with
  full permission from the teams.
- Re-run `Rscript analysis/run_all.R`. Its privacy scan must pass.
