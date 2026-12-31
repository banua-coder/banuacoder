const viewer = document.querySelector('#presentation')
const frame = viewer.querySelector('iframe')
const totalSlides = Number(viewer.dataset.total) || 17
let slide = 1
function syncSlide() {
  slide = Number(frame.contentWindow.location.hash.match(/^#\/(\d+)/)?.[1]) || 1
  document.querySelector('#counter').textContent = slide + ' / ' + totalSlides
  document.querySelector('#full').href = './slides/#/' + slide
  document.querySelector('#prev').disabled = slide === 1
  document.querySelector('#forward').disabled = slide === totalSlides
}
function changeSlide(by) {
  frame.contentWindow.location.hash = '/' + Math.min(totalSlides, Math.max(1, slide + by))
}
frame.onload = () => {
  frame.contentWindow.addEventListener('hashchange', syncSlide)
  syncSlide()
}
if (frame.contentDocument?.readyState === 'complete') frame.onload()
document.querySelector('#prev').onclick = () => changeSlide(-1)
document.querySelector('#forward').onclick = () => changeSlide(1)
const sections = [...document.querySelectorAll('main section')]
const [back, next] = document.querySelectorAll('footer button')
let current = 0
function update() {

  current = sections.findLastIndex(el => el.getBoundingClientRect().top <= innerHeight * .45)
  document.querySelector('#pos').textContent = '0' + (current + 1) + ' / 06'
  back.disabled = current <= 0
  next.disabled = current === sections.length - 1
}
function showView() {
  const target = document.getElementById(location.hash.slice(1))
  const presenting = !target || target === viewer
  document.body.classList.toggle('presenting', presenting)
  const section = target?.closest('section')
  ;(section || viewer).scrollIntoView({behavior:'instant'})
  update()
}
viewer.querySelectorAll('[data-slide]').forEach(button => {
  button.onclick = () => {
    changeSlide(Number(button.dataset.slide) - slide)
    viewer.scrollIntoView()
  }
})
addEventListener('hashchange',showView)
addEventListener('scroll', update, {passive:true})
showView()
back.onclick = () => sections[current-1]?.scrollIntoView()
next.onclick = () => sections[current+1]?.scrollIntoView()
addEventListener('keydown', e => {
  if (e.altKey || e.metaKey || e.ctrlKey) return
  if (document.body.classList.contains('presenting')) {
    if (e.key === 'ArrowLeft') changeSlide(-1)
    if (e.key === 'ArrowRight') changeSlide(1)
    return
  }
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
      const download = document.querySelector('#download')
      download.href = '#kontak'
      download.textContent = 'Hubungi kami'
      apk.href = '#kontak'
      apk.textContent = 'Hubungi Banua Coder ↓'
      message.textContent = 'Unduhan demo sudah ditutup. Tampilan aplikasi masih bisa dilihat di sini.'
      return
    }
    const date = new Date(data.expires*1000).toLocaleString('id-ID',{dateStyle:'long',timeStyle:'short',timeZone:'Asia/Makassar'})
    message.textContent = 'APK · 51,4 MB · Perlu internet. Demo tujuh hari ini berakhir pada '+date+' WITA. Gunakan data contoh. Potongan tidak berlaku di toko.'
    setTimeout(checkDemo,(data.seconds+1)*1000)
  } catch {
    message.textContent = 'Masa berlaku belum bisa diperiksa. Muat ulang halaman atau hubungi Ryan.'
  }
}
if (apk) checkDemo()
