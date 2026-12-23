// @ts-check
import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';

// GitHub Pages project site by default. For a custom domain, set SITE_URL=https://yourdomain.com and BASE_PATH=/
const site = process.env.SITE_URL ?? 'https://nathanagrace-coder.github.io';
const base = process.env.BASE_PATH ?? '/portfolio';

export default defineConfig({
  site,
  base,
  trailingSlash: 'always',
  integrations: [sitemap({ filter: (page) => !page.includes('/writing/template-post/') })],
  build: { inlineStylesheets: 'always' },
  compressHTML: true,
});
