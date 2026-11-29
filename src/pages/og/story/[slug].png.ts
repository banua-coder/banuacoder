/**
 * Build-time 1080x1920 story PNG for each published blog post:
 * /og/story/blog-<slug>.png (id) and /og/story/en-blog-<slug>.png (en).
 * Not linked from the sitemap or RSS (static assets only).
 */
import type { APIRoute, GetStaticPaths } from 'astro'
import { getCollection, getEntry } from 'astro:content'
import { generateStoryImage, type StoryOptions } from '../../../lib/og/story'
import { readingTime } from '../../../lib/reading-time'

export const getStaticPaths: GetStaticPaths = async () => {
  const posts = (await getCollection('blog')).filter((p) => !p.data.draft)
  return Promise.all(
    posts.map(async (p) => {
      const { locale, slug } = p.data
      const en = locale === 'en'
      const author = await getEntry('authors', p.data.author.id)
      const props: StoryOptions = {
        title: p.data.title,
        locale,
        url: `banuacoder.com${en ? '/en' : ''}/blog/${slug}/`,
        author: author?.data.name ?? 'Fajrian Aidil Pratama',
        date: p.data.publishedAt.toLocaleDateString(en ? 'en-US' : 'id-ID', { year: 'numeric', month: 'long', day: 'numeric' }),
        minutes: readingTime(p.body ?? p.data.description),
      }
      return { params: { slug: `${en ? 'en-' : ''}blog-${slug}` }, props }
    }),
  )
}

export const GET: APIRoute = async ({ props }) => {
  const png = await generateStoryImage(props as StoryOptions)
  return new Response(new Uint8Array(png), {
    headers: { 'Content-Type': 'image/png', 'Cache-Control': 'public, max-age=31536000, immutable' },
  })
}
