// Shared by SyncMergeDemo.astro (server render) and its script (client render).
export const esc = (s: string) => s.replace(/[&<>"]/g, (c) => '&#' + c.charCodeAt(0) + ';')
const code = (s: string) => `<code>${esc(s)}</code>`
// `x` in a string becomes code font
export const fmt = (s: string) => esc(s).replace(/`([^`]+)`/g, '<code>$1</code>')

export function render(L: Record<string, string>, s: any): string {
  const h = (k: string) => (s.hl.includes(k) ? ' hl' : '')
  // an empty key means a code-like value: monospace, never highlighted
  const kv = (k: string, v: string, key: string) => `<div class="kv${key ? h(key) : ' m'}"><dt>${code(k)}</dt><dd>${esc(v)}</dd></div>`
  const phone = (p: 'A' | 'B') => {
    const x = s[p]
    const rows = x.rows.map((r: any) => {
      const k = p + '.' + r.id
      return `<div class="card${r.del ? ' del' : ''}${h(k)}"><p class="t">${code(r.id)} ${esc(L.exp)}${r.del ? ` <span class="chip bad">${code('deleted_at')} ${esc(L.set)}</span>` : ''}</p><dl>${kv('amount_minor', r.amt, k + '.amt')}${kv('note', r.note, k + '.note')}${kv('category', r.cat, k + '.cat')}${kv('tags', r.tags, k + '.tags')}</dl></div>`
    }).join('')
    const out = x.out.length ? x.out.map((o: any) => `<div class="card${h(p + '.out.' + o.id)}"><p class="t">${code(o.id)} <span class="chip">${esc(o.op)}</span> <span class="chip f-${o.f || 'q'}">${esc(L[o.f || 'q'])}</span></p><dl>${kv('base_revision', String(o.base), '')}${kv('field_deltas', o.d, '')}${kv('vclock', o.vc, '')}${o.why ? kv('reason', o.why, '') : ''}</dl></div>`).join('') : `<p class="none">${esc(L.none)}</p>`
    return `<section class="col"><h4>${esc(L['ph' + p])}</h4><p class="st"><span class="chip ${x.on ? 'on' : 'off'}">${esc(x.on ? L.on : L.off)}</span>${x.act ? ` <span class="chip act">${esc(L[x.act])}</span>` : ''}</p>
<h5>${esc(L.row)}</h5>${rows}<h5>${esc(L.outbox)}</h5>${out}<h5>${esc(L.cursor)}</h5><p class="cur${h(p + '.cur')}"><code>${x.cur}</code></p>${x.n ? `<p class="note${h(p + '.n')}">${fmt(x.n)}</p>` : ''}</section>`
  }
  const S = s.S
  const log = S.log.map((e: any) => e.gap ? `<p class="gap">${esc(L.gap)}</p>` : `<div class="card${h('S.log.' + e.seq)}"><p class="t">${code('server_seq ' + e.seq)} <span class="chip">${esc(e.dev)}</span> <span class="chip">${esc(e.op)}</span></p><dl>${kv('field_deltas', e.d, '')}${kv('vclock', e.vc, '')}</dl></div>`).join('')
  const server = `<section class="col sv"><h4>${esc(L.server)}</h4><p class="st"><span class="chip">${esc(L.append)}</span></p><h5>${esc(L.log)}</h5>${log}<h5>${esc(L.cursors)}</h5><p class="cur${h('S.cur')}"><code>A: ${S.cA}</code> <code>B: ${S.cB}</code></p>${S.n ? `<p class="note${h('S.n')}">${fmt(S.n)}</p>` : ''}</section>`
  return phone('A') + server + phone('B')
}
