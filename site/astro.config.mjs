// @ts-check
import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';

// Live at https://nategrace.com (GitHub Pages, custom domain). Override with SITE_URL / BASE_PATH.
const site = process.env.SITE_URL ?? 'https://nategrace.com';
const base = process.env.BASE_PATH ?? '/';

export default defineConfig({
  site,
  base,
  trailingSlash: 'always',
  integrations: [sitemap()],
  build: { inlineStylesheets: 'always' },
  compressHTML: true,
});
