import { execFileSync } from 'node:child_process'
import { readFileSync, writeFileSync, existsSync, cpSync } from 'node:fs'
import { fileURLToPath } from 'node:url'

const cwd = fileURLToPath(new URL('../decks/bapenda-kota-palu/', import.meta.url))
const run = (...args) => execFileSync('pnpm', args, { cwd, stdio: 'inherit' })
if (!existsSync(cwd + 'node_modules/.bin/slidev')) {
  run('install', '--frozen-lockfile', '--ignore-scripts')
}
for (const [client, entry] of [['bapenda','slides.md'], ['cleo','cleo.md']]) {
  const base = '/proposal/' + client + '/slides/'
  const out = cwd + '../../dist' + base
  run('exec','slidev','build',entry,'--base',base,'--router-mode','hash','--without-notes','--out',out)
  const index = out + 'index.html'
  writeFileSync(index, readFileSync(index,'utf8').replace('<head>', '<head><meta name="robots" content="noindex,nofollow">'))
  if (client === 'cleo') {
    for (const name of ['card','reward','history']) {
      cpSync(cwd + '../../public/proposal/cleo/' + name + '.webp', out + 'assets/cleo/' + name + '.webp')
    }
  }
}
