const sections = [...document.querySelectorAll('main section')]
const [back, next] = document.querySelectorAll('footer button')
let current = 0
function update() {
  current = sections.findLastIndex(el => el.getBoundingClientRect().top <= innerHeight * .45)
  document.querySelector('#pos').textContent = '0' + (current + 1) + ' / 06'
  back.disabled = current <= 0
  next.disabled = current === sections.length - 1
}
addEventListener('scroll', update, {passive:true})
update()
back.onclick = () => sections[current-1]?.scrollIntoView()
next.onclick = () => sections[current+1]?.scrollIntoView()
addEventListener('keydown', e => {
  if (e.altKey || e.metaKey || e.ctrlKey) return
  if (e.key === 'ArrowLeft') back.click()
  if (e.key === 'ArrowRight') next.click()
})
const apk = document.querySelector('#apk')
async function checkDemo() {
  const message = document.querySelector('#window')
  try {
    const response = await fetch('./demo.php?check=' + Date.now(), {cache:'no-store'})
    const data = await response.json()
    if (!data.available) {
      apk.href = '#kontak'
      apk.textContent = 'Hubungi Banua Coder ↓'
      message.textContent = 'Unduhan demo sudah ditutup. Tampilan aplikasi masih bisa dilihat di sini.'
      return
    }
    const date = new Date(data.expires*1000).toLocaleString('id-ID',{dateStyle:'long',timeStyle:'short',timeZone:'Asia/Makassar'})
    message.textContent = 'APK · 48 MB · Perlu internet. Demo tujuh hari ini berakhir pada '+date+' WITA. Gunakan data contoh. Voucher tidak berlaku di toko.'
    setTimeout(checkDemo,(data.seconds+1)*1000)
  } catch {
    message.textContent = 'Masa berlaku belum bisa diperiksa. Muat ulang halaman atau hubungi Ryan.'
  }
}
if (apk) checkDemo()
