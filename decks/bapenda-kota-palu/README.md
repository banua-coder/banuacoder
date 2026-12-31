# Proposal Deck — Bapenda Kota Palu (Modernisasi Sipabeta)

Presentasi **Slidev** (17 slide, 16:9, Bahasa Indonesia) oleh **PT Banua Coder Indonesia** untuk **Badan Pendapatan Daerah (Bapenda) Kota Palu**.

## Struktur Visual

Mengikuti sistem identitas **The Prospectus** milik Banua Coder:
- Alternating plates: Ultramarine (`#0B1FD0`), Chalk (`#F1F3F9`), dan Deep Navy (`#060B2E`)
- Tipografi lokal: `Geist` (display), `Inter` (body), `JetBrains Mono` (folio & angka)
- Hairline grid 1px, sudut tajam (`0px`), tanpa gradasi dan bayangan

## Menjalankan Presentasi

```bash
cd decks/bapenda-kota-palu
pnpm dev
```

Buka URL yang ditampilkan di terminal (default `http://localhost:3030`).
- **Versi Cleo Mart** menggunakan `pnpm exec slidev cleo.md`
- **Navigasi:** panah kiri/kanan atau spasi
- **Mode overview semua slide:** tekan `O`

## Build & Export

```bash
# Build static SPA (siap deploy atau dibuka lewat server lokal)
pnpm build

# Export PDF siap kirim
pnpm export:pdf

# Export PNG per slide (untuk review visual)
pnpm export:png

# Export PowerPoint (.pptx editable)
pnpm export:pptx
```

> Catatan: skrip export menggunakan Google Chrome lokal di `/Applications/Google Chrome.app/Contents/MacOS/Google Chrome` bersama `playwright-chromium`.

## Publikasi

Dari root situs, jalankan `pnpm build` untuk membuat kedua presentasi di `dist/proposal/`. Gunakan `slides.md` untuk Sipabeta dan `cleo.md` untuk Cleo Mart. Keduanya menggunakan SlideFrame dan UiMorphComparison. Perbarui PDF setelah menyunting slide.

```bash
pnpm exec slidev export slides.md --output ../../public/proposal/bapenda/proposal.pdf --executable-path '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
pnpm exec slidev export cleo.md --output ../../public/proposal/cleo/proposal.pdf --executable-path '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
```
