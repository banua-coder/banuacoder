<template>
  <div class="w-full flex flex-col gap-0 border border-[#060B2E]/20 bg-white">
    <!-- Tier 01 -->
    <div class="grid grid-cols-12 border-b border-[#060B2E]/18">
      <div class="col-span-3 bg-[#0B1FD0] text-white p-2.5 flex flex-col justify-center">
        <span class="font-mono text-[8px] tracking-[0.14em] text-[#3DE0F2] uppercase">Lapisan 01</span>
        <span class="font-bold text-[12px] leading-tight mt-0.5">Kanal Warga &amp; Petugas</span>
      </div>
      <div class="col-span-9 p-2 grid grid-cols-2 gap-2.5 items-stretch">
        <div class="border border-[#060B2E]/15 p-2 bg-[#F7F8FC]">
          <div class="text-[11px] font-bold text-[#060B2E]">Aplikasi Mobile Flutter</div>
          <div class="text-[9.5px] text-[#454D6E] mt-0.5 leading-snug">
            Android &amp; iOS dari satu basis kode · Fondasi monorepo Archipelago
          </div>
        </div>
        <div class="border border-[#060B2E]/15 p-2 bg-[#F7F8FC]">
          <div class="text-[11px] font-bold text-[#060B2E]">Portal Web Responsif</div>
          <div class="text-[9.5px] text-[#454D6E] mt-0.5 leading-snug">
            Layanan mandiri &amp; dashboard monitoring real-time pimpinan Bapenda
          </div>
        </div>
      </div>
    </div>

    <!-- Connector row -->
    <div class="grid grid-cols-12 bg-[#ECEFF8] border-b border-[#060B2E]/18 py-0.5 px-3 items-center">
      <div class="col-span-3 font-mono text-[7.5px] uppercase tracking-[0.12em] text-[#454D6E]">
        Protokol Keamanan
      </div>
      <div class="col-span-9 flex items-center justify-between font-mono text-[8px] uppercase tracking-[0.1em] text-[#0A5C8A] font-medium">
        <span>↓ HTTPS / TLS 1.3</span>
        <span>↓ OAuth2 / OIDC</span>
        <span>↓ Token Rotation</span>
        <span>↓ Rate Limiting</span>
      </div>
    </div>

    <!-- Tier 02 -->
    <div class="grid grid-cols-12 border-b border-[#060B2E]/18">
      <div class="col-span-3 bg-[#060B2E] text-white p-2.5 flex flex-col justify-center">
        <span class="font-mono text-[8px] tracking-[0.14em] text-[#3DE0F2] uppercase">Lapisan 02</span>
        <span class="font-bold text-[12px] leading-tight mt-0.5">Lapisan Integrasi Aman</span>
      </div>
      <div class="col-span-9 p-2 grid grid-cols-3 gap-2 items-stretch">
        <div class="border border-[#060B2E]/15 p-2 bg-[#F7F8FC]">
          <div class="text-[10.5px] font-bold text-[#060B2E]">API Adapter Layer</div>
          <div class="text-[9px] text-[#454D6E] mt-0.5 leading-snug">
            Menghubungkan UI baru tanpa merombak sistem inti
          </div>
        </div>
        <div class="border border-[#060B2E]/15 p-2 bg-[#F7F8FC]">
          <div class="text-[10.5px] font-bold text-[#060B2E]">Audit Trail Penuh</div>
          <div class="text-[9px] text-[#454D6E] mt-0.5 leading-snug">
            Log akses, transaksi, &amp; status wajib pajak terlacak
          </div>
        </div>
        <div class="border border-[#060B2E]/15 p-2 bg-[#F7F8FC]">
          <div class="text-[10.5px] font-bold text-[#060B2E]">Siap Uji ITSA BSSN</div>
          <div class="text-[9px] text-[#454D6E] mt-0.5 leading-snug">
            Validasi input, OWASP MASVS &amp; proteksi data pribadi
          </div>
        </div>
      </div>
    </div>

    <!-- Connector row -->
    <div class="grid grid-cols-12 bg-[#ECEFF8] border-b border-[#060B2E]/18 py-0.5 px-3 items-center">
      <div class="col-span-3 font-mono text-[7.5px] uppercase tracking-[0.12em] text-[#454D6E]">
        Integrasi Terkendali
      </div>
      <div class="col-span-9 flex items-center justify-between font-mono text-[8px] uppercase tracking-[0.1em] text-[#0A5C8A] font-medium">
        <span>↓ Sinkronisasi Data Pajak</span>
        <span>↓ Rekonsiliasi Otomatis</span>
        <span>↓ Webhook Pembayaran Real-Time</span>
      </div>
    </div>

    <!-- Tier 03 -->
    <div class="grid grid-cols-12">
      <div class="col-span-3 bg-[#D9DEEE] text-[#060B2E] p-2.5 flex flex-col justify-center">
        <span class="font-mono text-[8px] tracking-[0.14em] text-[#0A5C8A] uppercase">Lapisan 03</span>
        <span class="font-bold text-[12px] leading-tight mt-0.5">Ekosistem Eksisting</span>
      </div>
      <div class="col-span-9 p-2 grid grid-cols-2 gap-2.5 items-stretch">
        <div class="border border-[#060B2E]/15 p-2 bg-[#FFFFFF]">
          <div class="text-[11px] font-bold text-[#060B2E]">Basis Data Pajak Daerah Bapenda</div>
          <div class="text-[9.5px] text-[#454D6E] mt-0.5 leading-snug">
            Data PBB-P2, BPHTB, &amp; pajak daerah tetap aman dan beroperasi normal
          </div>
        </div>
        <div class="border border-[#060B2E]/15 p-2 bg-[#FFFFFF]">
          <div class="text-[11px] font-bold text-[#060B2E]">Kanal Pembayaran Resmi</div>
          <div class="text-[9.5px] text-[#454D6E] mt-0.5 leading-snug">
            QRIS, Virtual Account, Bank Daerah &amp; payment gateway terverifikasi
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
