import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';

export default defineConfig({
  site: 'https://joabegranvile.github.io',
  base: '/joabe-portfolio',
  integrations: [sitemap()],
});
