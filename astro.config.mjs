// @ts-check
import { defineConfig } from 'astro/config'
import mdx from '@astrojs/mdx'
import sitemap from '@astrojs/sitemap'
import tailwindcss from '@tailwindcss/vite'

export default defineConfig({
  site: 'https://banuacoder.com',
  output: 'static',
  trailingSlash: 'always',
  // Legacy URL Google already knows (Search Console lists /pricing as 5xx/404). Pricing lives in the estimator.
  redirects: {
    '/pricing': '/estimate/',
    '/en/pricing': '/en/estimate/',
    '/work': '/portfolio/',
  },
  build: { format: 'directory' },
  i18n: {
    defaultLocale: 'id',
    locales: ['id', 'en'],
    routing: { prefixDefaultLocale: false },
    fallback: { en: 'id' },
  },
  integrations: [
    mdx(),
    sitemap({
      filter: (page) => !page.includes('/dev/') && !page.includes('/proposal/'),
      lastmod: new Date(),
      i18n: {
        defaultLocale: 'id',
        locales: {
          id: 'id-ID',
          en: 'en-US',
        },
      },
    }),
  ],
  vite: { plugins: [/** @type {any} */ (tailwindcss())] },
})
