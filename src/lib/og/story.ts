/**
 * Build-time 1080x1920 story image (Instagram / LinkedIn stories) for a blog post.
 * Same plate, fonts and logo mark as the OG images. Safe zones: nothing important
 * above y=250 or below y=1580 (story UI covers those bands).
 */
import satori from 'satori'
import { Resvg } from '@resvg/resvg-js'
import { PLATE, PLATE_LIFT, CYAN, logoDataUrl, geistFont, geistBold, geistBlack } from './generate'

export type StoryOptions = {
  title: string
  locale: 'id' | 'en'
  /** URL path without scheme, e.g. "banuacoder.com/blog/my-post/" */
  url: string
  author: string
  date: string
  minutes: number
}

const W = 1080
const H = 1920
const SAFE_X = 80

const copy = {
  id: { eyebrow: 'ARTIKEL', cta: 'Baca artikel lengkap', min: 'menit baca' },
  en: { eyebrow: 'ARTICLE', cta: 'Read the full article', min: 'min read' },
}

/** Pick a title size so long titles shrink first, then clamp with an ellipsis. */
const TITLE_MAX = 110
function titleSize(len: number): number {
  return len <= 40 ? 120 : len <= 70 ? 100 : 80
}

/** Cut at a word boundary and add an ellipsis when over TITLE_MAX. */
function clampTitle(t: string): string {
  if (t.length <= TITLE_MAX) return t
  return t.slice(0, TITLE_MAX).replace(/\s+\S*$/, '').replace(/[\s,;:.-]+$/, '') + '…'
}

/** Wrap a URL path at hyphens/slashes so long slugs never split mid-word. */
function wrapPath(path: string, limit = 34): string[] {
  const max = path.length <= limit ? limit : Math.ceil(path.length / Math.ceil(path.length / limit)) + 8
  const parts = path.match(/[^-/]+[-/]?|[-/]/g) ?? [path]
  const lines: string[] = []
  let cur = ''
  for (const p of parts) {
    if (cur && cur.length + p.length > max) { lines.push(cur); cur = p } else cur += p
  }
  if (cur) lines.push(cur)
  return lines
}

/** The left arc of the BC monogram, tonal on the plate. */
function arcDataUrl(): string {
  const svg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="224 762 32 126"><path d="M246.91,763.974l6.66,6.661c-10.99,8.825 -18.115,22.954 -18.115,38.867c0,15.912 7.125,30.042 18.115,38.867l-6.66,6.66c-12.681,-10.582 -20.835,-27.047 -20.835,-45.527c-0,-18.48 8.154,-34.946 20.835,-45.528Z" fill="${PLATE_LIFT}"/></svg>`
  return `data:image/svg+xml;base64,${Buffer.from(svg).toString('base64')}`
}

type Node = { type: string; props: Record<string, unknown> }
const box = (style: Record<string, unknown>, children?: unknown): Node => ({ type: 'div', props: { style: { display: 'flex', ...style }, children } })

export async function generateStoryImage(o: StoryOptions): Promise<Buffer> {
  const c = copy[o.locale]
  const title = clampTitle(o.title)
  const size = titleSize(title.length)
  const [host, ...rest] = o.url.replace(/\/$/, '').split('/')
  const path = rest.length ? `/${rest.join('/')}` : ''
  const metaLines = [o.author, `${o.date}  ·  ${o.minutes} ${c.min}`]

  const svg = await satori(
    box(
      { width: W, height: H, position: 'relative', overflow: 'hidden', backgroundColor: PLATE, fontFamily: '"Geist Variable", sans-serif' },
      [
        // giant tonal brand arc (the bracket from the BC monogram), decorative
        { type: 'img', props: { src: arcDataUrl(), width: 560, height: 2200, style: { position: 'absolute', right: -120, bottom: -420 } } },
        // logo row
        box({ position: 'absolute', left: SAFE_X, right: SAFE_X, top: 270, alignItems: 'center', justifyContent: 'space-between' }, [
          { type: 'img', props: { src: logoDataUrl(), width: 130, height: 103 } },
          box({ fontSize: 30, letterSpacing: '5px', color: CYAN }, c.eyebrow),
        ]),
        box({ position: 'absolute', left: SAFE_X, right: SAFE_X, top: 430, height: 2, background: 'rgba(255,255,255,0.3)' }),
        // title
        box({ position: 'absolute', left: SAFE_X, top: 500, width: W - SAFE_X * 2, height: 640, flexDirection: 'column', justifyContent: 'center' }, [
          {
            type: 'div',
            props: {
              style: { fontSize: size, fontWeight: 700, color: '#FFFFFF', lineHeight: 1.04, letterSpacing: `${Math.round(size * -0.04)}px` },
              children: title,
            },
          },
        ]),
        // meta
        box({ position: 'absolute', left: SAFE_X, right: SAFE_X, top: 1170, height: 2, background: 'rgba(255,255,255,0.3)' }),
        // two fixed lines (author, then date and reading time) so the meta never wraps into the call
        box({ position: 'absolute', left: SAFE_X, right: SAFE_X, top: 1192, flexDirection: 'column', fontSize: 34, letterSpacing: '1px', lineHeight: 1.3, color: '#C9D2FF' },
          metaLines.map((line) => box({}, line))),
        // call + url, inside the bottom safe zone
        box({ position: 'absolute', left: SAFE_X, right: SAFE_X, top: 1315, fontSize: 52, fontWeight: 700, color: CYAN }, c.cta),
        box({ position: 'absolute', left: SAFE_X, right: SAFE_X, top: 1395, flexDirection: 'column' }, [
          box({ fontSize: 52, fontWeight: 700, color: '#FFFFFF' }, host),
          ...wrapPath(path).map((line, i) => box({ marginTop: i ? 0 : 6, fontSize: 38, color: '#FFFFFF', lineHeight: 1.25 }, line)),
        ]),
      ],
    ) as never,
    {
      width: W,
      height: H,
      fonts: [
        { name: 'Geist Variable', data: geistFont, weight: 400, style: 'normal' },
        { name: 'Geist Variable', data: geistBold, weight: 700, style: 'normal' },
        { name: 'Geist Variable', data: geistBlack, weight: 800, style: 'normal' },
      ],
    },
  )
  return Buffer.from(new Resvg(svg, { fitTo: { mode: 'width', value: W } }).render().asPng())
}
