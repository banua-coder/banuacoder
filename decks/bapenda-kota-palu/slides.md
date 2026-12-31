---
theme: default
title: Proposal Modernisasi Aplikasi Pajak Daerah — Bapenda Kota Palu
author: PT Banua Coder Indonesia
info: |
  Usulan modernisasi bertahap aplikasi mobile layanan pajak daerah Kota Palu (Sipabeta) oleh PT Banua Coder Indonesia, Palu, Sulawesi Tengah.
aspectRatio: 16/9
canvasWidth: 980
colorSchema: light
fonts:
  provider: none
transition: fade
download: false
exportFilename: banuacoder-proposal-bapenda-kota-palu
htmlAttrs:
  lang: id
  dir: ltr
drawings:
  persist: false
presenter: false
selectable: true
---

<SlideFrame plate="blue" folio="PROPOSAL KERJA SAMA · 2026" section-right="PALU, SULAWESI TENGAH" numeral="26" numeral-size="290px" page="01 / 18">
  <div class="flex flex-col justify-between h-full py-2">
    <div class="flex items-center justify-between">
      <img src="/assets/brand/banuacoder-horizontal-dark.png" alt="Banua Coder" class="h-9 object-contain" />
      <span class="folio mute">DOKUMEN PRESENTASI EKSEKUTIF</span>
    </div>
    <div class="max-w-[740px] my-auto pt-4">
      <div class="folio signal mb-3">UNTUK PIMPINAN DAN TIM BAPENDA KOTA PALU</div>
      <h1 class="display text-white" style="font-size: 56px; line-height: 0.98;">
        Cek tagihan dan bayar PBB<br />lewat Sipabeta.
      </h1>
      <p class="mt-5 text-[15px] leading-relaxed mute max-w-[580px]">
        Usulan untuk memudahkan warga Palu memeriksa tagihan, memilih cara bayar, dan menyimpan bukti lunas di ponsel.
      </p>
    </div>
    <div class="grid grid-cols-3 pt-4 hairline-t max-w-[660px]">
      <div class="pr-4">
        <div class="folio mute">PENGUSUL</div>
        <div class="text-[12.5px] font-semibold text-white mt-0.5">PT Banua Coder Indonesia</div>
      </div>
      <div class="px-4 hairline-l">
        <div class="folio mute">DOMISILI</div>
        <div class="text-[12.5px] font-semibold text-white mt-0.5">Palu, Sulawesi Tengah</div>
      </div>
      <div class="pl-4 hairline-l">
        <div class="folio mute">REKAM JEJAK</div>
        <div class="text-[12.5px] font-semibold text-white mt-0.5">Berdiri sejak 2019</div>
      </div>
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="chalk" folio="№ 01 / KONTEKS STRATEGIS" numeral="01" numeral-size="220px" page="02 / 18">
  <div class="flex flex-col justify-between h-full py-1">
    <div class="grid grid-cols-12 gap-6 items-end">
      <div class="col-span-8">
        <h2 class="display text-[#060B2E]" style="font-size: 38px; line-height: 1.02;">
          Apa yang perlu warga lihat<br />saat membuka Sipabeta?
        </h2>
      </div>
      <div class="col-span-4 pb-1">
        <p class="text-[12px] leading-relaxed mute">
          Kami mengusulkan uji coba PBB-P2. Mulai dari satu tagihan, lalu ikuti prosesnya sampai warga menerima bukti pembayaran.
        </p>
      </div>
    </div>
    <div class="grid grid-cols-4 border-t border-b border-[#060B2E]/18 my-3 bg-white/70">
      <div class="p-4 flex flex-col justify-between">
        <span class="folio signal">TAGIHAN</span>
        <div class="display mono-figure text-[#060B2E] mt-2" style="font-size: 32px;">01</div>
        <span class="text-[10.5px] mute mt-1 leading-snug">Berapa yang harus dibayar?</span>
      </div>
      <div class="p-4 hairline-l flex flex-col justify-between">
        <span class="folio signal">OBJEK PAJAK</span>
        <div class="display mono-figure text-[#0B1FD0] mt-2" style="font-size: 32px;">02</div>
        <span class="text-[10.5px] mute mt-1 leading-snug">Apakah NOP dan wilayah sudah benar?</span>
      </div>
      <div class="p-4 hairline-l flex flex-col justify-between">
        <span class="folio signal">PEMBAYARAN</span>
        <div class="display mono-figure text-[#060B2E] mt-2" style="font-size: 32px;">03</div>
        <span class="text-[10.5px] mute mt-1 leading-snug">Bank mana yang bisa dipilih?</span>
      </div>
      <div class="p-4 hairline-l flex flex-col justify-between">
        <span class="folio signal">BUKTI LUNAS</span>
        <div class="display mono-figure text-[#060B2E] mt-2" style="font-size: 32px;">04</div>
        <span class="text-[10.5px] mute mt-1 leading-snug">Di mana buktinya tersimpan?</span>
      </div>
    </div>
    <div class="grid grid-cols-12 gap-6 items-center">
      <div class="col-span-8 p-3.5 bg-[#060B2E] text-white">
        <div class="folio text-[#3DE0F2]">CARA MENGUJI</div>
        <p class="text-[12.5px] leading-snug mt-1">
          Minta warga mencoba tanpa arahan. Catat berapa orang yang berhasil, berapa lama prosesnya, dan di bagian mana mereka meminta bantuan.
        </p>
      </div>
      <div class="col-span-4 text-[10px] mute leading-snug">
        <span class="folio text-[#060B2E] block mb-1">BAHAN KAJIAN</span>
        Cuplikan Google Play Sipabeta dan rancangan Banua Coder. Seluruh nilai transaksi dalam contoh ini merupakan simulasi.
      </div>
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="ink" folio="№ 02 / AUDIT VISUAL APLIKASI SAAT INI" numeral="02" numeral-size="220px" page="03 / 18">
  <div class="flex flex-col justify-between h-full py-1">
    <div class="flex items-end justify-between gap-6">
      <div>
        <h2 class="display text-[#F1F3F9]" style="font-size: 32px; line-height: 1.03;">
          Temuan langsung dari tampilan resmi<br />Sipabeta di Google Play Store.
        </h2>
      </div>
      <div class="text-right shrink-0">
        <div class="folio signal">SIPABETA · ANDROID</div>
        <div class="text-[9.5px] mute mt-0.5">Tangkapan layar publik resmi · Google Play</div>
      </div>
    </div>
    <div class="grid grid-cols-12 gap-5 my-2 items-stretch">
      <div class="col-span-7 grid grid-cols-3 gap-2.5">
        <div class="border border-[#F1F3F9]/25 bg-[#0A1038] flex flex-col overflow-hidden">
          <div class="h-[285px] bg-white flex items-center justify-center overflow-hidden p-1">
            <img src="/assets/sipabeta-current/play-beranda.webp" alt="Beranda Sipabeta saat ini" class="h-full w-auto object-contain" />
          </div>
          <div class="px-2 py-1.5 hairline-t flex items-center justify-between">
            <span class="folio signal" style="font-size: 8px;">01 · BERANDA</span>
            <span class="font-mono text-[7px] text-[#9BA5C9]">PLAY STORE</span>
          </div>
        </div>
        <div class="border border-[#F1F3F9]/25 bg-[#0A1038] flex flex-col overflow-hidden">
          <div class="h-[285px] bg-white flex items-center justify-center overflow-hidden p-1">
            <img src="/assets/sipabeta-current/play-daftar.webp" alt="Halaman Daftar Sipabeta saat ini" class="h-full w-auto object-contain" />
          </div>
          <div class="px-2 py-1.5 hairline-t flex items-center justify-between">
            <span class="folio signal" style="font-size: 8px;">02 · DAFTAR</span>
            <span class="font-mono text-[7px] text-[#9BA5C9]">PLAY STORE</span>
          </div>
        </div>
        <div class="border border-[#F1F3F9]/25 bg-[#0A1038] flex flex-col overflow-hidden">
          <div class="h-[285px] bg-white flex items-center justify-center overflow-hidden p-1">
            <img src="/assets/sipabeta-current/play-kantor.webp" alt="Info Kantor Sipabeta saat ini" class="h-full w-auto object-contain" />
          </div>
          <div class="px-2 py-1.5 hairline-t flex items-center justify-between">
            <span class="folio signal" style="font-size: 8px;">03 · INFO KANTOR</span>
            <span class="font-mono text-[7px] text-[#9BA5C9]">PLAY STORE</span>
          </div>
        </div>
      </div>
      <div class="col-span-5 flex flex-col justify-between border-t border-[#F1F3F9]/22">
        <div class="py-2.5 border-b border-[#F1F3F9]/18">
          <div class="folio signal" style="font-size: 8.5px;">01 · BERANDA</div>
          <div class="text-[11px] font-bold text-white mt-0.5">Banner terpotong &amp; tanpa status tagihan</div>
          <p class="text-[9.5px] mute mt-0.5 leading-snug">
            Teks <em>“tumbuhan Pajak”</em> terpotong dan bertumpuk, kartu panduan muncul ganda (2×), logo tenggelam di merah gelap, dan merek vendor <strong class="text-white">itax</strong> tampil di ilustrasi.
          </p>
        </div>
        <div class="py-2.5 border-b border-[#F1F3F9]/18">
          <div class="folio signal" style="font-size: 8.5px;">02 · ALUR DAFTAR KONTRADIKTIF</div>
          <div class="text-[11px] font-bold text-white mt-0.5">Petunjuk masuk dan daftar perlu dibedakan</div>
          <p class="text-[9.5px] mute mt-0.5 leading-snug">
            Judul halaman <em>“Daftar”</em> namun tautan bawah tetap tertulis <em>“Belum punya akun? daftar”</em>, dengan kapitalisasi <em>“Lanjutkan dengan google”</em>.
          </p>
        </div>
        <div class="py-2.5 border-b border-[#F1F3F9]/18 bg-[#3DE0F2]/8 px-2 -mx-2">
          <div class="folio signal" style="font-size: 8.5px;">03 · INFORMASI KANTOR</div>
          <div class="text-[11px] font-bold text-white mt-0.5">Nama kecamatan dan kota perlu diperiksa</div>
          <p class="text-[9.5px] mute mt-0.5 leading-snug">
            Tertulis <em>“Sidorejo, Kec. Arut Sel., Kota Palu ... <strong class="text-[#3DE0F2]">74111</strong>”</em>. Arut Selatan (74111) adalah <strong class="text-white">Kalteng</strong>—bukan <strong class="text-white">Jl. Baruga No. 2, Palu 94111</strong>.
          </p>
        </div>
        <div class="py-2.5">
          <div class="folio signal" style="font-size: 8.5px;">Dukungan untuk pengguna iPhone</div>
          <div class="text-[11px] font-bold text-white mt-0.5">Periksa kebutuhan pengguna iPhone</div>
          <p class="text-[9.5px] mute mt-0.5 leading-snug">
            Tentukan prioritas pengembangan iOS berdasarkan perangkat yang dipakai warga.
          </p>
        </div>
      </div>
    </div>
    <div class="flex items-center justify-between pt-0.5">
      <span class="text-[9.5px] mute">Audit objektif terhadap materi publik Google Play—bukan untuk menyalahkan, melainkan menunjukkan urgensi kontrol kualitas lokal.</span>
      <span class="folio signal">LIHAT SOLUSINYA →</span>
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="blue" folio="№ 03 / DAMPAK EKONOMI DAERAH" numeral="03" numeral-size="230px" page="04 / 18">
  <div class="flex flex-col justify-between h-full py-1">
    <div>
      <h2 class="display text-white" style="font-size: 40px; line-height: 0.99;">
        Apa yang bisa dikerjakan<br />bersama tim di Palu?
      </h2>
      <p class="text-[12.5px] mute mt-2 max-w-[660px]">
        Kami mengusulkan pertemuan rutin dengan petugas layanan dan tim IT. Setiap perubahan perlu diuji pada kasus yang mereka tangani sehari-hari.
      </p>
    </div>
    <div class="border border-white/25 my-2">
      <div class="grid grid-cols-12 border-b border-white/25 bg-[#060B2E]/35">
        <div class="col-span-3 p-2.5 folio mute">DIMENSI</div>
        <div class="col-span-4 p-2.5 hairline-l folio mute">PERTANYAAN UNTUK BAPENDA</div>
        <div class="col-span-5 p-2.5 hairline-l folio signal">MITRA LOKAL PALU · BANUA CODER</div>
      </div>
      <div class="grid grid-cols-12 border-b border-white/20 text-[11.5px]">
        <div class="col-span-3 p-2.5 font-semibold text-white">Ruang lingkup</div>
        <div class="col-span-4 p-2.5 hairline-l mute">Layanan mana yang paling sering memerlukan bantuan petugas?</div>
        <div class="col-span-5 p-2.5 hairline-l text-white font-medium bg-white/8">
          Mulai dari satu layanan dan satu kanal pembayaran. Sepakati batas pekerjaan sebelum pengembangan.
        </div>
      </div>
      <div class="grid grid-cols-12 border-b border-white/20 text-[11.5px]">
        <div class="col-span-3 p-2.5 font-semibold text-white">Koordinasi</div>
        <div class="col-span-4 p-2.5 hairline-l mute">Siapa yang menerima laporan dari warga?</div>
        <div class="col-span-5 p-2.5 hairline-l text-white font-medium bg-white/8">
          Tunjuk satu penanggung jawab di setiap tim dan tinjau laporan bersama setiap dua minggu.
        </div>
      </div>
      <div class="grid grid-cols-12 border-b border-white/20 text-[11.5px]">
        <div class="col-span-3 p-2.5 font-semibold text-white">Kepemilikan Aset</div>
        <div class="col-span-4 p-2.5 hairline-l mute">Siapa yang akan merawat aplikasi setelah serah terima?</div>
        <div class="col-span-5 p-2.5 hairline-l text-white font-medium bg-white/8">
          Siapkan kode sumber sesuai kontrak, dokumentasi API, dan pelatihan untuk tim Pemkot.
        </div>
      </div>
      <div class="grid grid-cols-12 text-[11.5px]">
        <div class="col-span-3 p-2.5 font-semibold text-white">Standar Rekayasa</div>
        <div class="col-span-4 p-2.5 hairline-l mute">Bagaimana tim tahu jika ada pembayaran yang tertunda?</div>
        <div class="col-span-5 p-2.5 hairline-l text-white font-medium bg-white/8">
          Cocokkan status transaksi dengan catatan bank dan tampilkan nomor referensi untuk petugas.
        </div>
      </div>
    </div>
    <div class="flex items-center gap-6 pt-1">
      <div class="folio signal">PRINSIP UTAMA</div>
      <div class="text-[12px] text-white/90">
        Uji satu alur bersama petugas sebelum memperluas layanan.
      </div>
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="chalk" folio="№ 04 / IDENTITAS SIPABETA &amp; UI KIT" numeral="04" numeral-size="210px" page="05 / 18">
  <div class="flex flex-col justify-between h-full py-1">
    <div class="flex items-end justify-between gap-6">
      <div>
        <h2 class="display text-[#060B2E]" style="font-size: 32px; line-height: 1.02;">
          Identitas baru Sipabeta:<br />mempertahankan daun kelor khas Palu.
        </h2>
      </div>
      <div class="text-right shrink-0">
        <div class="folio signal">ARCHIPELAGO · SIPABETA_UI_KIT</div>
        <div class="text-[9.5px] mute mt-0.5">18 komponen Flutter · Light &amp; Dark theme</div>
      </div>
    </div>
    <div class="grid grid-cols-12 gap-4 my-2 items-stretch">
      <div class="col-span-4 border border-[#060B2E]/20 bg-white p-3.5 flex flex-col justify-between">
        <div>
          <div class="flex items-center justify-between pb-1.5 mb-2.5 hairline-b">
            <span class="folio text-[#D9383E]" style="font-size: 8px;">LOGO SAAT INI</span>
            <span class="font-mono text-[7px] text-[#454D6E]">PLAY STORE</span>
          </div>
          <div class="h-[118px] bg-[#FAF8F8] border border-[#060B2E]/10 flex items-center justify-center p-2">
            <img src="/assets/sipabeta-current/play-logo-old.webp" alt="Logo Sipabeta saat ini" class="h-full w-auto object-contain" />
          </div>
          <div class="mt-2.5 grid grid-cols-2 gap-1.5">
            <div class="h-[44px] bg-[#8D080D] flex items-center justify-center p-1.5">
              <img src="/assets/sipabeta-current/play-logo-old.webp" alt="Uji kontras merah gelap" class="h-full w-auto object-contain" style="mix-blend-mode: multiply;" />
            </div>
            <div class="text-[8.5px] mute leading-snug flex items-center">
              Tenggelam di latar merah gelap; huruf “i” menyatu dengan batang daun.
            </div>
          </div>
        </div>
        <ul class="mt-2 pt-2 hairline-t text-[9px] mute flex flex-col gap-0.5">
          <li>· Kontras rendah &amp; terbaca seperti “Spabeta”</li>
          <li>· Tanpa sistem ikon aplikasi mandiri</li>
        </ul>
      </div>
      <div class="col-span-8 border-2 border-[#0F766E] bg-white p-3.5 flex flex-col justify-between">
        <div>
          <div class="flex items-center justify-between pb-1.5 mb-2.5 border-b border-[#0F766E]/25">
            <span class="folio text-[#0F766E]" style="font-size: 8px;">REBRAND USULAN · SIPABETA + DAUN KELOR GEOMETRIS</span>
            <span class="font-mono text-[7px] text-[#0F766E]">VECTOR SVG · SKALABEL</span>
          </div>
          <div class="grid grid-cols-12 gap-2.5">
            <div class="col-span-5 bg-[#F6F8F7] border border-[#DCE3E1] h-[118px] flex flex-col items-center justify-center gap-1.5 p-2">
              <img src="/assets/sipabeta-rebrand/sipabeta-logo-light.svg" alt="Sipabeta logo light" class="w-[155px] h-auto object-contain" />
              <span class="font-mono text-[6.8px] text-[#475569] uppercase tracking-wider">Warm Chalk · #F6F8F7</span>
            </div>
            <div class="col-span-5 bg-[#0B1B3B] h-[118px] flex flex-col items-center justify-center gap-1.5 p-2">
              <img src="/assets/sipabeta-rebrand/sipabeta-logo-dark.svg" alt="Sipabeta logo dark" class="w-[155px] h-auto object-contain" />
              <span class="font-mono text-[6.8px] text-[#A7F3D0] uppercase tracking-wider">Civic Navy · #0B1B3B</span>
            </div>
            <div class="col-span-2 bg-[#EEF3F1] border border-[#DCE3E1] h-[118px] flex flex-col items-center justify-center gap-1.5 p-2">
              <img src="/assets/sipabeta-rebrand/sipabeta-icon.svg" alt="Sipabeta app icon" class="w-12 h-12 object-contain" />
              <span class="font-mono text-[6.5px] text-[#0B1B3B] uppercase tracking-wider">App Icon</span>
            </div>
          </div>
        </div>
        <div class="grid grid-cols-4 gap-2 mt-2.5 pt-2.5 border-t border-[#060B2E]/12">
          <div class="flex items-center gap-2">
            <div class="w-6 h-6 shrink-0" style="background: #0F766E;"></div>
            <div>
              <div class="text-[8.5px] font-bold text-[#060B2E] leading-tight">Kelor Emerald</div>
              <div class="font-mono text-[7px] mute">#0F766E</div>
            </div>
          </div>
          <div class="flex items-center gap-2">
            <div class="w-6 h-6 shrink-0" style="background: #0B1B3B;"></div>
            <div>
              <div class="text-[8.5px] font-bold text-[#060B2E] leading-tight">Civic Navy</div>
              <div class="font-mono text-[7px] mute">#0B1B3B</div>
            </div>
          </div>
          <div class="flex items-center gap-2">
            <div class="w-6 h-6 shrink-0 border border-[#060B2E]/20" style="background: #F6F8F7;"></div>
            <div>
              <div class="text-[8.5px] font-bold text-[#060B2E] leading-tight">Warm Chalk</div>
              <div class="font-mono text-[7px] mute">#F6F8F7</div>
            </div>
          </div>
          <div class="flex items-center gap-2">
            <div class="w-6 h-6 shrink-0" style="background: #D97706;"></div>
            <div>
              <div class="text-[8.5px] font-bold text-[#060B2E] leading-tight">Amber Status</div>
              <div class="font-mono text-[7px] mute">#D97706</div>
            </div>
          </div>
        </div>
      </div>
    </div>
    <div class="grid grid-cols-12 gap-4 items-center">
      <div class="col-span-9 p-3 bg-[#0B1B3B] text-white flex items-center gap-4">
        <div class="display mono-figure text-[#34D399] shrink-0" style="font-size: 28px;">18</div>
        <div class="text-[10.5px] leading-snug">
          <strong>Komponen Flutter reusable (<span class="font-mono text-[#34D399]">sipabeta_ui_kit</span>)</strong> dibangun &amp; dirender nyata di <strong>Archipelago UI Studio</strong> standalone—mencakup Scaffold, AppBar, TaxCard, NoticeBanner, QrCard, ReceiptCard, OfficeCard, &amp; mode gelap siap produksi untuk Android dan iOS.
        </div>
      </div>
      <div class="col-span-3 text-[9px] mute leading-snug">
        <span class="folio text-[#0F766E] block mb-0.5">FILOSOFI</span>
        Daun kelor dalam perisai geometris melambangkan identitas lokal Kota Palu &amp; transparansi pajak.
      </div>
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="ink" folio="№ 05 / BEDAH UI 01 · BERANDA" numeral="05" numeral-size="220px" page="06 / 18">
  <div class="flex flex-col justify-between h-full py-0.5">
    <div class="flex items-end justify-between gap-4">
      <div>
        <h2 class="display text-[#F1F3F9]" style="font-size: 28px; line-height: 1.02;">
          Berapa tagihan yang harus saya bayar?
        </h2>
      </div>
      <span class="folio signal shrink-0">01 / 03 · INTERAKTIF</span>
    </div>
    <UiMorphComparison
      plate="ink"
      before-src="/assets/sipabeta-current/play-beranda.webp"
      after-src="/assets/sipabeta-rebrand/mock-home.png"
      before-label="PLAY STORE"
      after-label="SIPABETA BARU"
      :points="[
        {
          id: '01',
          title: 'Identitas & Kontras Header',
          wrong: 'Logo lama tenggelam di latar merah gelap; terbaca seperti “Spabeta”.',
          improved: 'Brand Sipabeta Daun Kelor kontras tinggi di header bersih milik penuh Pemkot Palu.',
          beforeBox: { top: '9%', left: '3%', width: '30%', height: '7%' },
          afterBox: { top: '3.6%', left: '3%', width: '40%', height: '6.2%' }
        },
        {
          id: '02',
          title: 'Ringkasan Tagihan Aktif',
          wrong: 'Banner “tumbuhan Pajak” terpotong & bertumpuk; tidak ada info nominal tagihan.',
          improved: 'Total tagihan aktif 2026 & kelurahan tampil jelas begitu aplikasi dibuka.',
          beforeBox: { top: '19%', left: '3%', width: '94%', height: '20%' },
          afterBox: { top: '10.6%', left: '3%', width: '94%', height: '7.8%' }
        },
        {
          id: '03',
          title: 'Pengingat Proaktif & NOP',
          wrong: 'Hanya 2 ikon polos tanpa kartu objek pajak atau pengingat jatuh tempo.',
          improved: 'Banner H-7 otomatis + kartu PBB-P2 ber-NOP dengan tombol “Bayar” langsung.',
          beforeBox: { top: '41%', left: '3%', width: '94%', height: '8.5%' },
          afterBox: { top: '19%', left: '3%', width: '94%', height: '22.8%' }
        },
        {
          id: '04',
          title: 'Katalog Layanan & Merek Vendor',
          wrong: 'Kartu panduan yang sama muncul dua kali.',
          improved: 'Warga bisa memilih PBB-P2, BPHTB, pajak usaha, atau salinan SPPT.',
          beforeBox: { top: '50.5%', left: '3%', width: '80%', height: '15.5%' },
          afterBox: { top: '45.8%', left: '3%', width: '94%', height: '25.8%' }
        }
      ]"
    />
    <div class="text-[8.8px] mute">
      Gunakan tombol <strong class="text-white">Morph Slider</strong> / <strong class="text-white">Auto-Morph</strong> saat presentasi langsung untuk animasi transisi sebelum → sesudah. Kanan: render Flutter nyata (data ilustratif).
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="chalk" folio="№ 06 / BEDAH UI 02 · CEK &amp; BAYAR PAJAK" numeral="06" numeral-size="220px" page="07 / 18">
  <div class="flex flex-col justify-between h-full py-0.5">
    <div class="flex items-end justify-between gap-4">
      <div>
        <h2 class="display text-[#060B2E]" style="font-size: 28px; line-height: 1.02;">
          Cek &amp; bayar: dari ketik ulang NOP ke satu layar QRIS.
        </h2>
      </div>
      <span class="folio signal shrink-0">02 / 03 · INTERAKTIF</span>
    </div>
    <UiMorphComparison
      plate="chalk"
      before-src="/assets/sipabeta-current/play-sppt.webp"
      after-src="/assets/sipabeta-rebrand/mock-pay.png"
      before-label="PLAY STORE"
      after-label="SIPABETA BARU"
      :points="[
        {
          id: '01',
          title: 'Input Objek Pajak (NOP)',
          wrong: 'Wajib pajak harus mengetik ulang 18 digit NOP secara manual setiap kali mengecek.',
          improved: 'Objek PBB-P2 & NOP tersimpan otomatis dari profil—tinggal ketuk untuk cek & bayar.',
          beforeBox: { top: '29%', left: '7%', width: '86%', height: '8%' },
          afterBox: { top: '10.5%', left: '4%', width: '92%', height: '10%' }
        },
        {
          id: '02',
          title: 'Transparansi Rincian & Denda',
          wrong: 'Formulir kosong hanya meminta input Tahun tanpa ringkasan pokok, lokasi, atau denda.',
          improved: 'Rincian tagihan meliputi jenis pajak, kelurahan, tahun 2026, jatuh tempo, & denda (Rp0).',
          beforeBox: { top: '37.5%', left: '7%', width: '86%', height: '7.5%' },
          afterBox: { top: '21.8%', left: '4%', width: '92%', height: '18.2%' }
        },
        {
          id: '03',
          title: 'Kanal Pembayaran Instan',
          wrong: 'Hanya tombol “Cek SPPT” sehingga butuh banyak perpindahan layar untuk melunasi.',
          improved: 'Pilihan QRIS Nasional & Virtual Account Bank Sulteng dengan CTA bayar dalam 1 alur.',
          beforeBox: { top: '45.5%', left: '7%', width: '86%', height: '5.5%' },
          afterBox: { top: '45.8%', left: '4%', width: '92%', height: '15.2%' }
        }
      ]"
    />
    <div class="text-[8.8px] mute">
      Menurunkan gesekan dari input manual berulang menjadi alur bayar &lt; 60 detik membantu meningkatkan konversi kepatuhan sukarela wajib pajak Kota Palu.
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="ink" folio="№ 07 / BEDAH UI 03 · INFO KANTOR" numeral="07" numeral-size="220px" page="08 / 18">
  <div class="flex flex-col justify-between h-full py-0.5">
    <div class="flex items-end justify-between gap-4">
      <div>
        <h2 class="display text-[#F1F3F9]" style="font-size: 28px; line-height: 1.02;">
          Info kantor: akurat untuk Kota Palu, lengkap kanal resminya.
        </h2>
      </div>
      <span class="folio signal shrink-0">03 / 03 · INTERAKTIF</span>
    </div>
    <UiMorphComparison
      plate="ink"
      before-src="/assets/sipabeta-current/play-kantor.webp"
      after-src="/assets/sipabeta-rebrand/mock-office.png"
      before-label="PLAY STORE"
      after-label="SIPABETA BARU"
      :points="[
        {
          id: '01',
          title: 'Akurasi Alamat Kantor',
          wrong: 'Cuplikan menampilkan “Sidorejo, Kec. Arut Sel., Kota Palu ... 74111” (alamat Kalteng).',
          improved: 'Konfirmasi alamat dengan petugas sebelum terbit. Usulan: Jl. Baruga No. 2, Kota Palu, Sulawesi Tengah 94111.',
          beforeBox: { top: '42.5%', left: '4%', width: '92%', height: '5.5%' },
          afterBox: { top: '27.8%', left: '4%', width: '92%', height: '7.2%' }
        },
        {
          id: '02',
          title: 'Kanal Resmi & Jam Layanan',
          wrong: 'Kartu polos datar tanpa tautan situs resmi, media sosial, atau info uji keamanan.',
          improved: 'Kartu layanan lengkap dengan jam WITA, bapenda.palukota.go.id, @bapendapalu, & ITSA.',
          beforeBox: { top: '49.5%', left: '2%', width: '96%', height: '11%' },
          afterBox: { top: '35.8%', left: '4%', width: '92%', height: '38%' }
        },
        {
          id: '03',
          title: 'Identitas Resmi & Navigasi',
          wrong: 'Header polos tanpa lencana verifikasi resmi dan bilah navigasi masih bergaya lama.',
          improved: 'Kartu brand Sipabeta Daun Kelor dengan lencana verifikasi resmi & navigasi bersih.',
          beforeBox: { top: '90.5%', left: '1%', width: '98%', height: '7%' },
          afterBox: { top: '11.4%', left: '6%', width: '88%', height: '9%' }
        }
      ]"
    />
    <div class="text-[8.8px] mute">
      Kontrol kualitas lokal menghilangkan kesalahan template luar daerah (Kotawaringin Barat 74111). Di slide berikutnya: celah layanan yang belum tersedia sama sekali hari ini →
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="chalk" folio="№ 08 / CELAH LAYANAN · BUKTI LUNAS &amp; SPPT" numeral="08" numeral-size="220px" page="09 / 18">
  <div class="flex flex-col justify-between h-full py-0.5">
    <div class="flex items-end justify-between gap-4">
      <div>
        <h2 class="display text-[#060B2E]" style="font-size: 28px; line-height: 1.02;">
          Celah di aplikasi saat ini: bukti lunas &amp; verifikasi QR.
        </h2>
      </div>
      <span class="folio signal shrink-0">FITUR BARU · PELENGKAP</span>
    </div>
    <div class="grid grid-cols-12 gap-6 items-center my-auto">
      <div class="col-span-4 flex justify-center">
        <img src="/assets/sipabeta-rebrand/mock-receipt.png" alt="Bukti Lunas &amp; SPPT ber-QR Sipabeta Baru" class="h-[340px] border-2 border-[#060B2E] bg-white object-contain" />
      </div>
      <div class="col-span-8 flex flex-col gap-2.5">
        <div class="bg-[#060B2E] text-white px-3.5 py-2.5">
          <div class="folio text-[#3DE0F2]">CELAH YANG BELUM TERSEDIA DI SIPABETA SAAT INI</div>
          <p class="text-[11px] text-white/95 mt-1 leading-snug">
            Di aplikasi Play Store hari ini, warga belum mendapatkan tanda terima lunas ber-QR, kode NTPD, maupun status transaksi tertunda secara mandiri—masih bergantung pada loket atau cetak manual.
          </p>
        </div>
        <div class="border-t border-[#060B2E]/20">
          <div class="grid grid-cols-12 gap-2.5 py-2.5 border-b border-[#060B2E]/16 items-start">
            <span class="col-span-1 folio signal pt-0.5">01</span>
            <div class="col-span-11">
              <div class="text-[13px] font-bold text-[#060B2E]">Verifikasi QR &amp; NTPD otomatis</div>
              <p class="text-[10.5px] mute mt-0.5 leading-snug">Setiap pelunasan menghasilkan QR &amp; kode NTPD yang dapat dipindai petugas lapangan untuk cek keaslian SPPT di portal Bapenda.</p>
            </div>
          </div>
          <div class="grid grid-cols-12 gap-2.5 py-2.5 border-b border-[#060B2E]/16 items-start">
            <span class="col-span-1 folio signal pt-0.5">02</span>
            <div class="col-span-11">
              <div class="text-[13px] font-bold text-[#060B2E]">Status transparan saat transaksi tertunda</div>
              <p class="text-[10.5px] mute mt-0.5 leading-snug">Bila konfirmasi bank belum masuk, warga melihat status “Menunggu konfirmasi” + nomor referensi agar tidak terjadi bayar ganda.</p>
            </div>
          </div>
          <div class="grid grid-cols-12 gap-2.5 py-2.5 border-b border-[#060B2E]/16 items-start">
            <span class="col-span-1 folio signal pt-0.5">03</span>
            <div class="col-span-11">
              <div class="text-[13px] font-bold text-[#060B2E]">Unduh SPPT &amp; bukti PDF mandiri</div>
              <p class="text-[10.5px] mute mt-0.5 leading-snug">Warga dapat menyimpan atau mencetak ulang bukti lunas kapan saja dari ponsel—mengurangi beban antrean loket Bapenda.</p>
            </div>
          </div>
          <div class="grid grid-cols-12 gap-2.5 py-2.5 border-b border-[#060B2E]/16 items-start">
            <span class="col-span-1 folio signal pt-0.5">04</span>
            <div class="col-span-11">
              <div class="text-[13px] font-bold text-[#060B2E]">Data resmi siap audit</div>
              <p class="text-[10.5px] mute mt-0.5 leading-snug">Mencantumkan nominal, objek pajak, status lunas, dan kantor resmi Jl. Baruga No. 2, Palu 94111 secara akurat.</p>
            </div>
          </div>
        </div>
      </div>
    </div>
    <div class="text-[9.5px] mute">Konsep layar Flutter nyata via Archipelago UI Studio · Data simulasi · Bukan bukti bayar resmi.</div>
  </div>
</SlideFrame>

<!--
Di tiga slide sebelumnya kami membandingkan layar yang sudah ada. Khusus layar Bukti Lunas & SPPT ber-QR ini, tampilannya belum tersedia sama sekali di aplikasi Play Store saat ini—sehingga kami tampilkan sebagai celah layanan nyata yang dapat kami lengkapi langsung pada Fase 1.
Begitu wajib pajak melunasi tagihan, warga langsung menerima tanda terima ber-QR dan kode NTPD untuk verifikasi petugas, status "Menunggu konfirmasi" bila jaringan bank sedang lambat agar tidak terjadi bayar ganda, serta unduhan PDF mandiri untuk mengurangi antrean di loket.
-->

---

<SlideFrame plate="blue" folio="№ 09 / PENDEKATAN BERTAHAP" numeral="09" numeral-size="220px" page="10 / 18">
  <div class="flex flex-col justify-between h-full py-1">
    <div>
      <h2 class="display text-white" style="font-size: 38px; line-height: 1.02;">
        Tiga fase terukur.<br />Tanpa mengganggu layanan yang berjalan.
      </h2>
      <p class="text-[12px] mute mt-2 max-w-[660px]">
        Kami tidak menyarankan perombakan berisiko tinggi sekaligus. Transisi dilakukan bertahap sehingga penerimaan pajak daerah tetap berjalan lancar setiap hari.
      </p>
    </div>
    <div class="grid grid-cols-3 border border-white/25 my-2">
      <div class="p-4 flex flex-col justify-between bg-white/6">
        <div>
          <div class="flex items-center justify-between pb-2 hairline-b">
            <span class="folio signal">FASE 01 · PRIORITAS</span>
            <span class="folio mute">MOBILE</span>
          </div>
          <h3 class="display text-[21px] text-white mt-3 leading-tight">
            Modernisasi Aplikasi Mobile
          </h3>
          <p class="text-[11px] mute mt-1.5 leading-relaxed">
            Uji coba Android untuk PBB-P2 dengan satu kanal pembayaran. Pengembangan iOS dapat dibahas setelah evaluasi.
          </p>
        </div>
        <ul class="mt-3 pt-2.5 hairline-t flex flex-col gap-1.5 text-[10.5px] text-white/95">
          <li>· Antarmuka &amp; alur bayar baru</li>
          <li>· Integrasi QRIS / VA &amp; SPPT mandiri</li>
          <li>· Pengingat jatuh tempo H-7 / H-1</li>
          <li>· Siap uji keamanan ITSA BSSN</li>
        </ul>
      </div>
      <div class="p-4 hairline-l flex flex-col justify-between">
        <div>
          <div class="flex items-center justify-between pb-2 hairline-b">
            <span class="folio signal">FASE 02 · EKSPANSI</span>
            <span class="folio mute">WEB &amp; PETUGAS</span>
          </div>
          <h3 class="display text-[21px] text-white mt-3 leading-tight">
            Portal Web &amp; Dashboard Bapenda
          </h3>
          <p class="text-[11px] mute mt-1.5 leading-relaxed">
            Menyatukan layanan wajib pajak web, aplikasi monitoring petugas lapangan, dan visibilitas pimpinan secara real-time.
          </p>
        </div>
        <ul class="mt-3 pt-2.5 hairline-t flex flex-col gap-1.5 text-[10.5px] text-white/95">
          <li>· Dashboard realisasi per wilayah</li>
          <li>· Aplikasi verifikasi petugas / lurah</li>
          <li>· Analitik kepatuhan &amp; tunggakan</li>
          <li>· Single Sign-On (OAuth2 / OIDC)</li>
        </ul>
      </div>
      <div class="p-4 hairline-l flex flex-col justify-between">
        <div>
          <div class="flex items-center justify-between pb-2 hairline-b">
            <span class="folio signal">FASE 03 · KEMANDIRIAN</span>
            <span class="folio mute">OWNERSHIP</span>
          </div>
          <h3 class="display text-[21px] text-white mt-3 leading-tight">
            Kemandirian Penuh Tanpa Lock-In
          </h3>
          <p class="text-[11px] mute mt-1.5 leading-relaxed">
            Peralihan ekosistem backend modular sesuai kebutuhan Bapenda serta penguatan tim teknis internal Pemerintah Kota Palu.
          </p>
        </div>
        <ul class="mt-3 pt-2.5 hairline-t flex flex-col gap-1.5 text-[10.5px] text-white/95">
          <li>· Kode sumber sesuai kontrak</li>
          <li>· Dokumentasi API &amp; arsitektur lengkap</li>
          <li>· Pelatihan &amp; transfer pengetahuan</li>
          <li>· SLA pendampingan hybrid &amp; bulanan</li>
        </ul>
      </div>
    </div>
    <div class="flex items-center justify-between pt-1">
      <span class="folio mute">PRINSIP TRANSISI: ZERO DOWNTIME · INTEGRASI AMAN</span>
      <span class="text-[11px] text-white/90">Durasi dan skema pengadaan disesuaikan setelah audit teknis API eksisting.</span>
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="chalk" folio="№ 10 / ARSITEKTUR &amp; KEAMANAN" numeral="10" numeral-size="220px" page="11 / 18">
  <div class="flex flex-col justify-between h-full py-1">
    <div class="grid grid-cols-12 gap-6 items-end">
      <div class="col-span-8">
        <h2 class="display text-[#060B2E]" style="font-size: 33px; line-height: 1.03;">
          Terhubung aman ke sistem eksisting.<br />Ringan di perangkat warga.
        </h2>
      </div>
      <div class="col-span-4 pb-0.5 text-[11px] mute leading-snug">
        Dirancang mengikuti standar keamanan aplikasi publik dan siap melalui asesmen lanjutan bersama BSSN.
      </div>
    </div>
    <div class="my-1.5">
      <ArchitectureDiagram />
    </div>
    <div class="grid grid-cols-4 border-t border-b border-[#060B2E]/18 bg-white">
      <div class="p-2.5">
        <div class="folio signal">01 · KEAMANAN</div>
        <div class="text-[12px] font-bold text-[#060B2E] mt-1">Siap ITSA BSSN</div>
        <div class="text-[10px] mute mt-0.5 leading-snug">Standar OAuth2/OIDC, enkripsi TLS, &amp; perlindungan data pribadi.</div>
      </div>
      <div class="p-2.5 hairline-l">
        <div class="folio signal">02 · PERFORMA</div>
        <div class="text-[12px] font-bold text-[#060B2E] mt-1">Target &lt; 16 ms (60 fps)</div>
        <div class="text-[10px] mute mt-0.5 leading-snug">Tetap responsif di smartphone Android kelas menengah di Palu.</div>
      </div>
      <div class="p-2.5 hairline-l">
        <div class="folio signal">03 · FONDASI</div>
        <div class="text-[12px] font-bold text-[#060B2E] mt-1">Monorepo Archipelago</div>
        <div class="text-[10px] mute mt-0.5 leading-snug">Arsitektur Flutter modular buatan Banua Coder (76 brick).</div>
      </div>
      <div class="p-2.5 hairline-l">
        <div class="folio signal">04 · KEPEMILIKAN</div>
        <div class="text-[12px] font-bold text-[#060B2E] mt-1">Zero Vendor Lock-In</div>
        <div class="text-[10px] mute mt-0.5 leading-snug">Repositori bersih, teruji otomatis, mudah dirawat tim mana pun.</div>
      </div>
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="blue" folio="№ 11 / TENTANG BANUA CODER" numeral="11" numeral-size="220px" page="12 / 18">
  <div class="flex flex-col justify-between h-full py-1">
    <div class="grid grid-cols-12 gap-6 items-end">
      <div class="col-span-7">
        <div class="folio signal mb-2">PT BANUA CODER INDONESIA · PALU</div>
        <h2 class="display text-white" style="font-size: 35px; line-height: 1.02;">
          Banua Coder<br />berbasis di Palu.
        </h2>
      </div>
      <div class="col-span-5 text-[11.5px] mute leading-relaxed pb-1">
        Sejak 2019, kami mengembangkan aplikasi untuk bisnis dan pemerintah daerah. Tim kami menangani desain, integrasi, pengujian, dan pemeliharaan.
      </div>
    </div>
    <div class="grid grid-cols-4 border-t border-b border-white/25 my-2">
      <div class="p-3.5">
        <div class="folio mute">BERDIRI SEJAK</div>
        <div class="display mono-figure text-white mt-1.5" style="font-size: 36px;">2019</div>
        <div class="text-[10px] mute mt-1">Berbasis di Palu, Sulteng</div>
      </div>
      <div class="p-3.5 hairline-l">
        <div class="folio mute">STUDI KASUS</div>
        <div class="display mono-figure text-white mt-1.5" style="font-size: 36px;">18+</div>
        <div class="text-[10px] mute mt-1">Sistem web, mobile &amp; SDK</div>
      </div>
      <div class="p-3.5 hairline-l">
        <div class="folio mute">INSTANSI PUBLIK</div>
        <div class="display mono-figure text-white mt-1.5" style="font-size: 36px;">6</div>
        <div class="text-[10px] mute mt-1">BPS RI, Pemprov &amp; Pemkab</div>
      </div>
      <div class="p-3.5 hairline-l">
        <div class="folio mute">KOLABORASI GLOBAL</div>
        <div class="display mono-figure text-[#3DE0F2] mt-1.5" style="font-size: 36px;">100K+</div>
        <div class="text-[10px] mute mt-1">Unduhan global · rating 4,9★</div>
      </div>
    </div>
    <div>
      <div class="folio mute mb-2">KLIEN &amp; MITRA SEKTOR PUBLIK YANG TELAH MEMPERCAYAI KAMI</div>
      <div class="grid grid-cols-6 gap-2.5">
        <div class="logo-tile h-16 px-2.5 flex flex-col items-center justify-center gap-1">
          <img src="/assets/clients/bps.svg" alt="BPS RI" class="h-8 object-contain" />
          <span class="font-mono text-[6.8px] text-[#060B2E] uppercase tracking-wider text-center leading-none">BPS RI</span>
        </div>
        <div class="logo-tile h-16 px-2.5 flex flex-col items-center justify-center gap-1">
          <img src="/assets/clients/pemprov-sulteng.svg" alt="Pemprov Sulteng" class="h-8 object-contain" />
          <span class="font-mono text-[6.8px] text-[#060B2E] uppercase tracking-wider text-center leading-none">Pemprov Sulteng</span>
        </div>
        <div class="logo-tile h-16 px-2.5 flex flex-col items-center justify-center gap-1">
          <img src="/assets/clients/pemprov-sulsel.svg" alt="Pemprov Sulsel" class="h-8 object-contain" />
          <span class="font-mono text-[6.8px] text-[#060B2E] uppercase tracking-wider text-center leading-none">Pemprov Sulsel</span>
        </div>
        <div class="logo-tile h-16 px-2.5 flex flex-col items-center justify-center gap-1">
          <img src="/assets/clients/pemkab-gowa.png" alt="Pemkab Gowa" class="h-8 object-contain" />
          <span class="font-mono text-[6.8px] text-[#060B2E] uppercase tracking-wider text-center leading-none">Pemkab Gowa</span>
        </div>
        <div class="logo-tile h-16 px-2.5 flex flex-col items-center justify-center gap-1">
          <img src="/assets/clients/pemkab-donggala.png" alt="Pemkab Donggala" class="h-8 object-contain" />
          <span class="font-mono text-[6.8px] text-[#060B2E] uppercase tracking-wider text-center leading-none">Pemkab Donggala</span>
        </div>
        <div class="logo-tile h-16 px-2.5 flex flex-col items-center justify-center gap-1">
          <img src="/assets/clients/brantas-inti-utama.png" alt="PT Brantas Inti Utama" class="h-7 object-contain" />
          <span class="font-mono text-[6.8px] text-[#060B2E] uppercase tracking-wider text-center leading-none">Brantas Inti</span>
        </div>
      </div>
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="chalk" folio="№ 12 / LATAR BELAKANG PENDIRI" numeral="12" numeral-size="220px" page="13 / 18">
  <div class="grid grid-cols-12 gap-6 h-full items-stretch py-1">
    <div class="col-span-7 flex flex-col justify-between pr-2">
      <div>
        <div class="folio signal">FOUNDER &amp; DIRECTOR · PUTRA DAERAH SULAWESI TENGAH</div>
        <h2 class="display text-[#060B2E] mt-1" style="font-size: 36px; line-height: 1.0;">
          Fajrian Aidil Pratama
        </h2>
        <p class="text-[11.5px] mute mt-2 leading-relaxed">
          Ryan tumbuh di Sulawesi Tengah. Sebelum mengembangkan layanan publik bersama Banua Coder, ia ikut membangun aplikasi keuangan di Indonesia.
        </p>
      </div>
      <div class="border-t border-[#060B2E]/18 my-2">
        <div class="folio mute py-2">PENGALAMAN APLIKASI BERSKALA BESAR (DATA GOOGLE PLAY)</div>
        <div class="grid grid-cols-3 border border-[#060B2E]/18 bg-white">
          <div class="p-2.5 flex flex-col items-center justify-center gap-1">
            <img src="/assets/companies/goto-financial.png" alt="GoTo Financial" class="h-6 object-contain" />
            <span class="font-mono text-[7px] font-bold text-[#0B1FD0] uppercase tracking-wider text-center">GoPay · 100M+ · 4,6★</span>
            <span class="font-mono text-[6.5px] text-[#454D6E] uppercase tracking-wider text-center">Mobile Platform</span>
          </div>
          <div class="p-2.5 border-l border-[#060B2E]/15 flex flex-col items-center justify-center gap-1">
            <img src="/assets/companies/stockbit.svg" alt="Stockbit / Bibit" class="h-5 object-contain" />
            <span class="font-mono text-[7px] font-bold text-[#0B1FD0] uppercase tracking-wider text-center">5M+ · Bibit 10M+ (4,8★)</span>
            <span class="font-mono text-[6.5px] text-[#454D6E] uppercase tracking-wider text-center">Mobile Platform</span>
          </div>
          <div class="p-2.5 border-l border-[#060B2E]/15 flex flex-col items-center justify-center gap-1">
            <img src="/assets/companies/reku.png" alt="Reku" class="h-6 object-contain" />
            <span class="font-mono text-[7px] font-bold text-[#0B1FD0] uppercase tracking-wider text-center">Reku · 1M+ · 4,5★</span>
            <span class="font-mono text-[6.5px] text-[#454D6E] uppercase tracking-wider text-center">Mobile Engineering</span>
          </div>
        </div>
      </div>
      <div class="grid grid-cols-2 gap-3 text-[10.5px]">
        <div class="p-2.5 bg-white border border-[#060B2E]/15">
          <div class="folio signal">SKALA TERUJI</div>
          <div class="text-[#060B2E] font-semibold mt-0.5">115 Juta+ Unduhan Gabungan</div>
          <div class="mute leading-snug mt-0.5">Pengalaman di tim aplikasi keuangan membantu kami menguji kasus seperti transaksi tertunda dan koneksi terputus.</div>
        </div>
        <div class="p-2.5 bg-[#060B2E] text-white">
          <div class="folio text-[#3DE0F2]">KOMITMEN LANGSUNG</div>
          <div class="font-semibold mt-0.5">Ryan memimpin tim teknis</div>
          <div class="text-[#9BA5C9] leading-snug mt-0.5">Ryan akan memimpin kajian awal, merancang integrasi, dan meninjau hasil pengujian.</div>
        </div>
      </div>
    </div>
    <div class="col-span-5 pl-5 hairline-l flex flex-col justify-between">
      <div>
        <img src="/assets/founder/ryan-v2.webp" alt="Ryan, pendiri Banua Coder" class="w-full object-cover" style="height:280px;object-position:50% 34%"/>
      </div>
      <div class="p-3 bg-white border border-[#060B2E]/15 mt-2">
        <div class="folio signal">PRODUK YANG KAMI KEMBANGKAN</div>
        <div class="text-[11px] mute mt-1.5 leading-snug">
          <a class="font-bold text-[#0B1FD0] underline" href="https://cektrans.banuacoder.com" target="_blank" rel="noopener">CekTrans</a> membantu penumpang Trans Palu dan Trans Donggala melihat posisi bus dan perkiraan waktu tiba langsung dari browser.
        </div>
        <div class="text-[11px] mute mt-1.5 leading-snug">
          <strong class="text-[#060B2E]">Archipelago</strong> membantu developer memulai proyek Flutter dengan CLI dan template siap pakai.
        </div>
      </div>
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="ink" folio="№ 13 / STUDI KASUS PAJAK DAERAH" numeral="13" numeral-size="220px" page="14 / 18">
  <div class="flex flex-col justify-between h-full py-1">
    <div>
      <h2 class="display text-[#F1F3F9]" style="font-size: 36px; line-height: 1.02;">
        Pengalaman langsung membangun<br />aplikasi pajak &amp; retribusi daerah.
      </h2>
      <p class="text-[11.5px] mute mt-1.5 max-w-[660px]">
        Kami memahami alur kerja Bapenda, struktur NOP, audit trail pembayaran, dan kebutuhan UX lintas usia—dari skala kabupaten hingga provinsi.
      </p>
    </div>
    <div class="grid grid-cols-2 gap-5 my-2">
      <div class="border border-[#F1F3F9]/22 bg-white/4 flex flex-col overflow-hidden">
        <div class="h-[180px] bg-[#0B1FD0] overflow-hidden border-b border-[#F1F3F9]/20 flex items-center justify-center p-1">
          <img src="/assets/portfolio/patonro-cover.webp" alt="Aplikasi Patonro Kabupaten Gowa" class="h-full w-auto object-contain" />
        </div>
        <div class="p-3.5 flex flex-col gap-2">
          <div class="flex items-center justify-between">
            <div class="flex items-center gap-2.5">
              <div class="logo-tile w-8 h-8 p-1 flex items-center justify-center">
                <img src="/assets/clients/pemkab-gowa.png" alt="Pemkab Gowa" class="h-full object-contain" />
              </div>
              <div>
                <div class="display text-[19px] text-white leading-none">Patonro</div>
                <div class="font-mono text-[7.5px] text-[#9BA5C9] uppercase tracking-wider mt-0.5">Pemkab Gowa · Skala Kabupaten</div>
              </div>
            </div>
            <span class="folio signal">AKTIF · DES 2025</span>
          </div>
          <p class="text-[10.5px] mute leading-snug">
            Kemitraan PT Brantas Inti Utama. Dashboard tagihan per jenis pajak, pencarian NOP, integrasi <em>payment gateway</em>, riwayat bukti bayar, &amp; notifikasi H-7 / H-1.
          </p>
          <div class="font-mono text-[7.5px] text-[#3DE0F2] uppercase tracking-[0.12em]">
            Flutter · Laravel · REST API · Payment Gateway
          </div>
        </div>
      </div>
      <div class="border border-[#F1F3F9]/22 bg-white/4 flex flex-col overflow-hidden">
        <div class="h-[180px] bg-[#0B1FD0] overflow-hidden border-b border-[#F1F3F9]/20 flex items-center justify-center p-1">
          <img src="/assets/portfolio/lontara-cover.webp" alt="Aplikasi Lontara Sulawesi Selatan" class="h-full w-auto object-contain" />
        </div>
        <div class="p-3.5 flex flex-col gap-2">
          <div class="flex items-center justify-between">
            <div class="flex items-center gap-2.5">
              <div class="logo-tile w-8 h-8 p-1 flex items-center justify-center">
                <img src="/assets/clients/pemprov-sulsel.svg" alt="Pemprov Sulsel" class="h-full object-contain" />
              </div>
              <div>
                <div class="display text-[19px] text-white leading-none">Lontara</div>
                <div class="font-mono text-[7.5px] text-[#9BA5C9] uppercase tracking-wider mt-0.5">Pemprov Sulsel · Skala Provinsi</div>
              </div>
            </div>
            <span class="folio signal">AKTIF · DES 2025</span>
          </div>
          <p class="text-[10.5px] mute leading-snug">
            Kemitraan PT Brantas Inti Utama. Login berbasis NIK/NPWP, daftar tagihan multi-kategori lintas kabupaten/kota, pembayaran terintegrasi, &amp; filter riwayat transaksi.
          </p>
          <div class="font-mono text-[7.5px] text-[#3DE0F2] uppercase tracking-[0.12em]">
            Flutter · Laravel · REST API · Google Play
          </div>
        </div>
      </div>
    </div>
    <div class="text-[10.5px] mute pt-0.5">
      Relevansi untuk Bapenda Kota Palu: tim kami tidak perlu belajar domain pajak daerah dari nol—kami siap beradaptasi cepat dengan regulasi dan data lokal Kota Palu.
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="chalk" folio="№ 14 / PORTFOLIO SEKTOR PUBLIK" numeral="14" numeral-size="220px" page="15 / 18">
  <div class="flex flex-col justify-between h-full py-1">
    <div>
      <h2 class="display text-[#060B2E]" style="font-size: 36px; line-height: 1.02;">
        Dipercaya di Sulawesi Tengah<br />dan lembaga statistik nasional.
      </h2>
    </div>
    <div class="grid grid-cols-12 gap-4 my-2 items-stretch">
      <div class="col-span-3 border border-[#060B2E]/18 bg-white flex flex-col overflow-hidden">
        <div class="h-[195px] bg-[#F7F8FC] border-b border-[#060B2E]/15 flex items-center justify-center p-2">
          <img src="/assets/portfolio/pico-1.webp" alt="PICO Sulteng" class="h-full object-contain" />
        </div>
        <div class="p-2.5">
          <div class="folio signal">PEMPROV SULTENG · 2021</div>
          <div class="text-[12.5px] font-bold text-[#060B2E] mt-0.5">PICO Sulteng</div>
          <div class="text-[9.5px] mute mt-0.5 leading-snug">Platform informasi publik COVID-19 resmi: mobile Flutter, web portal, &amp; REST API.</div>
        </div>
      </div>
      <div class="col-span-3 border border-[#060B2E]/18 bg-white flex flex-col overflow-hidden">
        <div class="h-[195px] bg-[#060B2E] border-b border-[#060B2E]/15 flex items-center justify-center p-2">
          <img src="/assets/portfolio/siap-2.webp" alt="Siap Donggala" class="h-full object-contain" />
        </div>
        <div class="p-2.5">
          <div class="folio signal">PEMKAB DONGGALA · 2021</div>
          <div class="text-[12.5px] font-bold text-[#060B2E] mt-0.5">Siap Donggala</div>
          <div class="text-[9.5px] mute mt-0.5 leading-snug">Sistem SDM, absensi QR digital, cuti, &amp; pelaporan kepegawaian aktif.</div>
        </div>
      </div>
      <div class="col-span-6 flex flex-col gap-3">
        <div class="border border-[#060B2E]/18 bg-white p-3.5 flex-1 flex flex-col justify-between">
          <div>
            <div class="flex items-center justify-between">
              <span class="folio signal">DINAS BMPR PROV. SULTENG · 2024</span>
              <img src="/assets/clients/pemprov-sulteng.svg" alt="Pemprov Sulteng" class="h-6 object-contain" />
            </div>
            <div class="display text-[20px] text-[#060B2E] mt-1.5">Surat BMPR</div>
            <p class="text-[10.5px] mute mt-1 leading-relaxed">
              Aplikasi mobile tata persuratan &amp; disposisi berjenjang dengan notifikasi push real-time, tanda tangan digital, serta jejak audit lengkap untuk mendukung akuntabilitas birokrasi di Palu.
            </p>
          </div>
          <div class="font-mono text-[7.5px] text-[#0A5C8A] uppercase tracking-[0.12em] mt-2">
            Flutter · Laravel · Tanda Tangan Digital · Audit Trail
          </div>
        </div>
        <div class="border border-[#060B2E]/18 bg-[#060B2E] text-white p-3.5 flex-1 flex flex-col justify-between">
          <div>
            <div class="flex items-center justify-between">
              <span class="folio text-[#3DE0F2]">BADAN PUSAT STATISTIK (BPS) RI · 2023–2024</span>
              <div class="logo-tile px-1.5 py-0.5"><img src="/assets/clients/bps.svg" alt="BPS RI" class="h-5 object-contain" /></div>
            </div>
            <div class="display text-[20px] text-white mt-1.5">SDK &amp; Engine Standar Nasional</div>
            <p class="text-[10.5px] text-[#9BA5C9] mt-1 leading-relaxed">
              Membangun <strong class="text-white">bps_sso_sdk</strong> (OAuth2/OIDC &amp; Chrome Custom Tabs), <strong class="text-white">stadata_flutter_sdk</strong>, FormGear Engine &amp; Builder, serta perangkat metrik performa di ekosistem BPS.
            </p>
          </div>
          <div class="font-mono text-[7.5px] text-[#3DE0F2] uppercase tracking-[0.12em] mt-2">
            OAuth2/OIDC · pub.dev · Enterprise Security Compliance
          </div>
        </div>
      </div>
    </div>
    <div class="text-[10.5px] mute pt-0.5">
      Seluruh proyek di atas merupakan portofolio publik terverifikasi yang dapat diperiksa langsung di <strong>banuacoder.com</strong>.
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="blue" folio="№ 15 / STANDAR KUALITAS &amp; PERFORMA" numeral="15" numeral-size="220px" page="16 / 18">
  <div class="grid grid-cols-12 gap-6 h-full items-center py-1">
    <div class="col-span-6 flex flex-col justify-between h-full py-1">
      <div>
        <div class="folio signal">STANDAR PRODUK KONSUMER &amp; INTERNASIONAL</div>
        <h2 class="display text-white mt-1.5" style="font-size: 31px; line-height: 1.04;">
          Dibangun dengan tolok ukur<br />global, terukur dengan angka.
        </h2>
      </div>
      <div class="border border-white/25 bg-white/6 p-3.5 mt-2">
        <div class="folio signal">KOLABORASI PRODUK INTERNASIONAL (ANONIM)</div>
        <div class="display text-[21px] text-white mt-1">100.000+ Unduhan · 4,9★ · Pasar Global</div>
        <p class="text-[10.5px] mute mt-1 leading-relaxed">
          Keterlibatan pada pengembangan aplikasi konsumer sosial/media (1.600+ ulasan, rating 4,9★) dan platform lelang digital real-time untuk klien teknologi berbasis Timur Tengah—termasuk optimasi feed, sinkronisasi transaksi, dan <em>deep linking</em>.
        </p>
      </div>
      <div class="border border-[#3DE0F2]/60 bg-[#060B2E] p-3.5 mt-2.5">
        <div class="flex items-center justify-between">
          <span class="folio text-[#3DE0F2]">AUDIT PERFORMA · MASJID SEJUTA PEMUDA (2025)</span>
          <span class="folio text-white">60 FPS</span>
        </div>
        <div class="grid grid-cols-3 gap-2 items-center my-2">
          <div>
            <div class="mono-figure text-[24px] font-bold text-[#A9B6FF] leading-none">62,8 ms</div>
            <div class="text-[8.5px] mute mt-0.5">Frame time awal (jank)</div>
          </div>
          <div class="text-center font-mono text-[18px] text-[#3DE0F2]">→</div>
          <div>
            <div class="mono-figure text-[24px] font-bold text-[#3DE0F2] leading-none">&lt; 16 ms</div>
            <div class="text-[8.5px] text-white mt-0.5">Stabil setelah audit</div>
          </div>
        </div>
        <p class="text-[10px] text-[#9BA5C9] leading-snug">
          Dibuktikan secara objektif dengan Flutter Performance Overlay &amp; Rebuild Rainbow—tanpa merombak fitur yang sudah berjalan.
        </p>
      </div>
    </div>
    <div class="col-span-6 flex flex-col gap-2">
      <div class="folio mute">CUPLIKAN PENGALAMAN FINTECH SEBELUMNYA (BRANDING DISEMBUNYIKAN)</div>
      <div class="grid grid-cols-12 gap-3">
        <div class="col-span-7 border border-white/25 bg-[#060B2E] p-2">
          <img src="/assets/founder/work-1.webp" alt="Contoh antarmuka fintech light dan dark mode" class="w-full h-[225px] object-cover object-top" />
          <div class="font-mono text-[7px] text-[#A9B6FF] uppercase tracking-wider mt-1.5">
            Fintech Consumer · Light / Dark Mode
          </div>
        </div>
        <div class="col-span-5 border border-white/25 bg-[#060B2E] p-2">
          <img src="/assets/founder/work-3.webp" alt="Contoh antarmuka fintech reward" class="w-full h-[225px] object-cover object-top" />
          <div class="font-mono text-[7px] text-[#A9B6FF] uppercase tracking-wider mt-1.5">
            Fintech Consumer · Flow Transaksi
          </div>
        </div>
      </div>
      <div class="text-[9.5px] mute leading-snug mt-0.5">
        Kerahasiaan klien dijaga penuh; cuplikan ditampilkan untuk menunjukkan kerapian tipografi, kontras, dan kejelasan informasi finansial yang kami bawa ke Sipabeta.
      </div>
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="chalk" folio="№ 16 / USULAN LANGKAH AWAL" numeral="16" numeral-size="220px" page="17 / 18">
  <div class="flex flex-col justify-between h-full py-1">
    <div>
      <h2 class="display text-[#060B2E]" style="font-size: 38px; line-height: 1.02;">
        Perkiraan biaya uji coba PBB-P2<br />Rp183 juta termasuk kajian awal.
      </h2>
      <p class="text-[12px] mute mt-2 max-w-[660px]">
        Estimasi Banua Coder untuk satu kanal pembayaran. Biaya akhir mengikuti hasil kajian dan mekanisme pengadaan Pemkot.
      </p>
    </div>
    <div class="grid grid-cols-3 border border-[#060B2E]/20 bg-white my-2">
      <div class="p-4 flex flex-col justify-between">
        <div>
          <div class="folio signal">KAJIAN · 2 MINGGU</div>
          <div class="display mono-figure text-[#0B1FD0] mt-2" style="font-size: 40px;">Rp18 jt</div>
          <h3 class="display text-[19px] text-[#060B2E] mt-2 leading-tight">Kajian dan prototipe</h3>
          <p class="text-[11px] mute mt-1.5 leading-relaxed">
            Petakan kendala warga, tinjau API, lalu uji prototipe bersama petugas. Kajian ini mencakup rancangan layar dan spesifikasi integrasi.
          </p>
        </div>
        <div class="pt-2.5 mt-3 hairline-t font-mono text-[8px] uppercase tracking-[0.1em] text-[#060B2E]">
          Spesifikasi integrasi
        </div>
      </div>
      <div class="p-4 hairline-l flex flex-col justify-between bg-[#F7F8FC]">
        <div>
          <div class="folio signal">UJI COBA · 12–16 MINGGU</div>
          <div class="display mono-figure text-[#0B1FD0] mt-2" style="font-size: 40px;">Rp165 jt</div>
          <h3 class="display text-[19px] text-[#060B2E] mt-2 leading-tight">Pengembangan Android</h3>
          <p class="text-[11px] mute mt-1.5 leading-relaxed">
            Kembangkan aplikasi Android, hubungkan tagihan dan satu kanal pembayaran, lalu uji bukti lunas bersama tim Bapenda.
          </p>
        </div>
        <div class="pt-2.5 mt-3 hairline-t font-mono text-[8px] uppercase tracking-[0.1em] text-[#060B2E]">
          Dokumentasi dan pelatihan
        </div>
      </div>
      <div class="p-4 hairline-l flex flex-col justify-between">
        <div>
          <div class="folio signal">OPSIONAL · PER BULAN</div>
          <div class="display mono-figure text-[#0B1FD0] mt-2" style="font-size: 40px;">Rp9 jt</div>
          <h3 class="display text-[19px] text-[#060B2E] mt-2 leading-tight">Dukungan teknis</h3>
          <p class="text-[11px] mute mt-1.5 leading-relaxed">
            Alokasi maksimal 24 jam per bulan pada hari kerja untuk memantau layanan, menangani kendala, dan menyusun laporan.
          </p>
        </div>
        <div class="pt-2.5 mt-3 hairline-t font-mono text-[8px] uppercase tracking-[0.1em] text-[#060B2E]">
          Laporan bulanan
        </div>
      </div>
    </div>
    <div class="p-3 bg-[#060B2E] text-white flex items-center justify-between">
      <div class="text-[11.5px]">
Belum termasuk pajak, hosting, biaya pihak ketiga, penggantian sistem lama, atau pengembangan iOS.
      </div>
      <span class="folio text-[#3DE0F2] shrink-0 ml-4">DISKUSI LANJUTAN →</span>
    </div>
  </div>
</SlideFrame>

---

<SlideFrame plate="blue" folio="№ 17 / MARI BERDISKUSI" numeral="19" numeral-size="280px" page="18 / 18">
  <div class="flex flex-col justify-between h-full py-2">
    <div class="my-auto max-w-[740px]">
      <div class="folio signal mb-3">PENUTUP · PT BANUA CODER INDONESIA</div>
      <h2 class="display text-white" style="font-size: 46px; line-height: 0.98;">
        Mari kita periksa satu tagihan<br />bersama petugas layanan.
      </h2>
      <p class="mt-4 text-[14px] mute leading-relaxed max-w-[590px]">
        Dalam 30 menit, kita bisa meninjau alur PBB-P2 dari awal sampai bukti lunas. Cukup gunakan data simulasi.
      </p>
      <div class="mt-5 inline-flex items-center gap-3 bg-white text-[#0B1FD0] px-5 py-2.5 text-[12px] font-bold tracking-wide uppercase">
        <span><a href="https://wa.me/6287784808269" target="_blank" rel="noopener">Hubungi Ryan lewat WhatsApp →</a></span>
      </div>
    </div>
    <div class="grid grid-cols-12 pt-4 hairline-t items-end gap-4">
      <div class="col-span-3">
        <img src="/assets/brand/banuacoder-horizontal-dark.png" alt="Banua Coder" class="h-7 object-contain" />
        <div class="text-[10px] mute mt-1">Palu, Sulawesi Tengah</div>
      </div>
      <div class="col-span-3 hairline-l pl-4">
        <div class="folio mute">KONTAK LANGSUNG</div>
        <div class="text-[11.5px] font-semibold text-white mt-0.5">Fajrian Aidil Pratama</div>
        <div class="text-[10px] mute">Founder &amp; Director</div>
      </div>
      <div class="col-span-3 hairline-l pl-4">
        <div class="folio mute">WHATSAPP</div>
        <div class="text-[11.5px] font-semibold text-white mono-figure mt-0.5">+62 877-8480-8269</div>
        <div class="text-[10px] mute">Senin–Jumat, 09:00–17:00 WITA</div>
      </div>
      <div class="col-span-3 hairline-l pl-4">
        <div class="folio mute">EMAIL &amp; SITUS</div>
        <div class="text-[11.5px] font-semibold text-white mt-0.5">contact@banuacoder.com</div>
        <div class="text-[10px] text-[#3DE0F2] mono-figure">banuacoder.com</div>
      </div>
    </div>
  </div>
</SlideFrame>
