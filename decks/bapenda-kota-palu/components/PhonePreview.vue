<template>
  <div class="flex flex-col items-center">
    <!-- Crisp 0-radius architectural device frame -->
    <div
      class="w-[244px] bg-white text-[#060B2E] border-2 border-[#060B2E] flex flex-col overflow-hidden"
    >
      <!-- Status bar -->
      <div class="flex items-center justify-between px-3 py-1.5 bg-[#060B2E] text-white">
        <span class="font-mono text-[8px] tracking-widest uppercase">09:41 WITA</span>
        <span class="font-mono text-[7.5px] tracking-wider text-[#3DE0F2] uppercase">ANDROID · iOS</span>
      </div>

      <!-- App top bar -->
      <div class="flex items-center justify-between px-3 py-2.5 border-b border-[#060B2E]/15 bg-[#F7F8FC]">
        <div>
          <div class="font-bold text-[10px] tracking-tight leading-none text-[#060B2E]">
            SIPABETA
          </div>
          <div class="font-mono text-[7px] uppercase tracking-[0.12em] text-[#454D6E] mt-0.5">
            Bapenda Kota Palu
          </div>
        </div>
        <span class="font-mono text-[7px] uppercase tracking-[0.1em] px-1.5 py-0.5 border border-[#0B1FD0] text-[#0B1FD0] font-medium">
          Wajib Pajak
        </span>
      </div>

      <!-- Body -->
      <div class="p-2.5 flex flex-col gap-2 bg-[#F1F3F9]">
        <!-- Active bill block (Ultramarine) -->
        <div class="bg-[#0B1FD0] text-white p-2 border border-[#060B2E]/20">
          <div class="flex items-center justify-between">
            <span class="font-mono text-[7.5px] uppercase tracking-[0.12em] text-[#A9B6FF]">
              PBB-P2 · 2026
            </span>
            <span class="font-mono text-[7px] uppercase tracking-wider px-1 py-0.5 bg-[#3DE0F2] text-[#060B2E] font-medium">
              Aktif
            </span>
          </div>
          <div class="font-mono text-[7.5px] text-[#A9B6FF] mt-1.5 tracking-tight">
            NOP 72.71.030.004.012-0048.0
          </div>
          <div class="text-[15px] font-bold tracking-tight leading-tight mt-1">
            Simulasi Tagihan
          </div>
          <div class="text-[8px] text-[#A9B6FF] mt-0.5">
            Jatuh Tempo 30 Sep 2026 · Palu Timur
          </div>
          <div class="mt-2.5 bg-white text-[#0B1FD0] text-[8.5px] font-bold tracking-wide text-center py-1.5 uppercase">
            Bayar via QRIS / VA →
          </div>
        </div>

        <!-- 2x2 Quick service hairline grid -->
        <div>
          <div class="font-mono text-[7px] uppercase tracking-[0.14em] text-[#454D6E] mb-1">
            Layanan Cepat
          </div>
          <div class="grid grid-cols-2 border-t border-l border-[#060B2E]/15 bg-white">
            <div class="p-2 border-r border-b border-[#060B2E]/15">
              <div class="font-mono text-[7px] text-[#0A5C8A]">01</div>
              <div class="text-[8.5px] font-semibold text-[#060B2E] leading-tight mt-0.5">Cek PBB-P2</div>
            </div>
            <div class="p-2 border-r border-b border-[#060B2E]/15">
              <div class="font-mono text-[7px] text-[#0A5C8A]">02</div>
              <div class="text-[8.5px] font-semibold text-[#060B2E] leading-tight mt-0.5">BPHTB</div>
            </div>
            <div class="p-2 border-r border-b border-[#060B2E]/15">
              <div class="font-mono text-[7px] text-[#0A5C8A]">03</div>
              <div class="text-[8.5px] font-semibold text-[#060B2E] leading-tight mt-0.5">Cetak SPPT</div>
            </div>
            <div class="p-2 border-r border-b border-[#060B2E]/15">
              <div class="font-mono text-[7px] text-[#0A5C8A]">04</div>
              <div class="text-[8.5px] font-semibold text-[#060B2E] leading-tight mt-0.5">Pajak Usaha</div>
            </div>
          </div>
        </div>

        <!-- Recent verified receipt -->
        <div class="bg-white border border-[#060B2E]/15 px-2.5 py-2 flex items-center justify-between">
          <div>
            <div class="text-[8px] font-semibold text-[#060B2E] leading-tight">SPPT PBB-P2 · 2025</div>
            <div class="font-mono text-[6.8px] text-[#0A5C8A] uppercase tracking-wider mt-0.5">
              Lunas · Terverifikasi
            </div>
          </div>
          <div class="font-mono text-[7px] uppercase tracking-wider px-1.5 py-1 border border-[#060B2E]/25 text-[#060B2E]">
            PDF QR
          </div>
        </div>
      </div>

      <!-- Bottom navigation strip -->
      <div class="grid grid-cols-4 border-t border-[#060B2E]/15 bg-white py-1.5 text-center">
        <div class="font-mono text-[6.8px] font-bold text-[#0B1FD0] uppercase">Beranda</div>
        <div class="font-mono text-[6.8px] text-[#5E6788] uppercase">Tagihan</div>
        <div class="font-mono text-[6.8px] text-[#5E6788] uppercase">Bukti</div>
        <div class="font-mono text-[6.8px] text-[#5E6788] uppercase">Profil</div>
      </div>
    </div>

    <!-- Explicit caption -->
    <div class="folio text-[#454D6E] text-center mt-1.5 leading-snug" style="font-size: 7.4px; letter-spacing: 0.08em;">
      Konsep antarmuka usulan (data ilustratif)<br />Android &amp; iOS · Bahasa Indonesia
    </div>
  </div>
</template>
