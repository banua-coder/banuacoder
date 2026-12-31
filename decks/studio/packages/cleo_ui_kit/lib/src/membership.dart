import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../cleo_ui_kit.dart';

enum CleoPage {
  home,
  card,
  reward,
  history,
  account,
  promo,
  store,
  inbox,
  confirm,
  success,
}

String number(int n) => n.toString().replaceAllMapped(
  RegExp(r'(\d)(?=(\d{3})+$)'),
  (m) => '${m[1]}.',
);

abstract final class CleoPoints {
  static const minimum = 100;
  static const rate = 100;
  static String value(int points) => 'Rp${number(points * rate)}';
  static String? error(int points, int balance) {
    if (points < minimum) return 'Minimal 100 poin';
    if (points > balance) return 'Saldo poin tidak cukup';
    return null;
  }
}

const rust = CleoColors.rust500;
const gap = SizedBox(height: 16);
const small = SizedBox(height: 6);

class CleoBalance extends StatelessWidget {
  const CleoBalance(this.balance, {super.key, this.onRedeem, this.onCard});
  final int balance;
  final VoidCallback? onRedeem, onCard;
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      gradient: const LinearGradient(
        colors: [CleoColors.rust700, rust],
        end: Alignment.bottomRight,
      ),
    ),
    padding: const EdgeInsets.all(20),
    child: DefaultTextStyle(
      style: Theme.of(context).textTheme.bodyMedium!
          .copyWith(color: Colors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(child: Text('Saldo poin')),
              const CleoIcon(CleoIcons.sparkle, color: CleoColors.honey200),
            ],
          ),
          Text(
            '${number(balance)} poin',
            style: Theme.of(context).textTheme.displayMedium!
                .copyWith(color: Colors.white),
          ),
          small,
          Text('Setara ${CleoPoints.value(balance)}'),
          if (onCard != null) ...[
            gap,
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: CleoColors.honey200,
                foregroundColor: CleoColors.ink800,
                minimumSize: const Size(0, 50),
              ),
              onPressed: onCard,
              icon: const CleoIcon(CleoIcons.barcode),
              label: const Text('Tampilkan kartu'),
            ),
            if (onRedeem != null)
              TextButton(
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                onPressed: onRedeem,
                child: const Text('Tukar poin'),
              ),
          ],
        ],
      ),
    ),
  );
}

class CleoMember extends StatefulWidget {
  const CleoMember({super.key, this.initial = CleoPage.home});
  final CleoPage initial;
  @override
  State<CleoMember> createState() => _MemberState();
}

class _MemberState extends State<CleoMember> {
  late CleoPage page = widget.initial;
  late final transactions = <int>[
    if (page == CleoPage.history || page == CleoPage.success) 100,
  ];
  int get balance => 1240 - transactions.fold<int>(0, (a, b) => a + b);
  final input = TextEditingController(text: '100');
  int get points => int.tryParse(input.text) ?? 0;
  bool qr = false;
  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  void go(CleoPage p) {
    FocusScope.of(context).unfocus();
    setState(() {
      if (p == CleoPage.reward && page != CleoPage.confirm) input.text = '100';
      page = p;
    });
  }

  void back() => go(page == CleoPage.confirm ? CleoPage.reward : CleoPage.home);
  static const tabs = [
    CleoPage.home,
    CleoPage.history,
    CleoPage.reward,
    CleoPage.account,
  ];
  Widget action(String label, VoidCallback? onTap) => FilledButton(
    style: FilledButton.styleFrom(
      backgroundColor: rust,
      foregroundColor: Colors.white,
      minimumSize: const Size(0, 52),
    ),
    onPressed: onTap,
    child: Text(label),
  );
  Widget item(
    CleoIconData icon,
    String title,
    String detail, [
    CleoPage? dest,
  ]) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        leading: CircleAvatar(
          backgroundColor: CleoColors.honey100,
          child: CleoIcon(icon, color: rust),
        ),
        title: Text(title),
        subtitle: Text(detail),
        trailing: dest == null ? null : const CleoIcon(CleoIcons.chevronRight),
        onTap: dest == null ? null : () => go(dest),
      ),
    ),
  );
  Widget title(String text) =>
      Text(text, style: Theme.of(context).textTheme.headlineLarge);
  Widget get promo => Material(
    color: CleoColors.sage200,
    borderRadius: BorderRadius.circular(20),
    child: InkWell(
      onTap: page == CleoPage.home ? () => go(CleoPage.promo) : null,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PROMO MEMBER',
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 1.3,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  small,
                  title('Hemat Rp5.000'),
                  small,
                  const Text('Belanja minimal Rp75.000'),
                ],
              ),
            ),
            Image.asset('assets/mascot.png', package: 'cleo_ui_kit', width: 88),
          ],
        ),
      ),
    ),
  );
  List<Widget> content() {
    final error = CleoPoints.error(points, balance);
    switch (page) {
      case CleoPage.home:
        return [
          CleoBalance(
            balance,
            onCard: () => go(CleoPage.card),
            onRedeem: () => go(CleoPage.reward),
          ),
          gap,
          promo,
          gap,
          title('Aktivitas terakhir'),
          small,
          item(
            CleoIcons.history,
            transactions.isEmpty
                ? '+240 poin'
                : '−${number(transactions.last)} poin',
            transactions.isEmpty
                ? 'Belanja di Cleo Mart'
                : 'Tukar poin • ${CleoPoints.value(transactions.last)}',
            CleoPage.history,
          ),
          item(CleoIcons.mapPin, 'Cari toko', 'Lihat jam buka', CleoPage.store),
        ];
      case CleoPage.card:
        return [
          FittedBox(
            child: SizedBox(
              width: 360,
              child: CleoFoilCard(
                tier: 'Member',
                name: 'Rani Putri',
                id: 'DEMO0024',
                points: number(balance),
              ),
            ),
          ),
          gap,
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('Barcode')),
              ButtonSegment(value: true, label: Text('QR')),
            ],
            selected: {qr},
            onSelectionChanged: (s) => setState(() => qr = s.first),
          ),
          gap,
          CleoBarcodeStrip(
            code: 'DEMO0024',
            memberCode: 'DEMO0024',
            mode: qr ? CleoBarcodeMode.qr : CleoBarcodeMode.code128,
          ),
          gap,
          const Text(
            'Kode contoh ini tidak berlaku di kasir.',
            textAlign: TextAlign.center,
          ),
          gap,
          action('Tukar poin', () => go(CleoPage.reward)),
        ];
      case CleoPage.reward:
        return [
          CleoBalance(balance),
          gap,
          title('Mau pakai berapa poin?'),
          small,
          const Text('1 poin = Rp100  •  Minimal 100 poin'),
          gap,
          TextField(
            controller: input,
            onChanged: (_) => setState(() {}),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(7),
            ],
            decoration: InputDecoration(
              suffixText: 'poin',
              labelText: 'Jumlah poin',
              border: const OutlineInputBorder(),
              errorText: error,
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final n in {100, 250, balance})
                if (n >= 100 && n <= balance)
                  ChoiceChip(
                    label: Text(n == balance ? 'Semua' : number(n)),
                    selected: points == n,
                    onSelected: (_) =>
                        setState(() => input.text = n.toString()),
                  ),
            ],
          ),
          gap,
          item(
            CleoIcons.ticket,
            'Potongan belanja',
            error == null ? CleoPoints.value(points) : '—',
          ),
          if (error == null)
            Text('Sisa saldo ${number(balance - points)} poin'),
          gap,
          action('Lanjut', error == null ? () => go(CleoPage.confirm) : null),
        ];
      case CleoPage.confirm:
        return [
          title('Gunakan ${number(points)} poin?'),
          gap,
          item(CleoIcons.ticket, 'Potongan belanja', CleoPoints.value(points)),
          item(
            CleoIcons.gift,
            'Sisa saldo',
            '${number(balance - points)} poin',
          ),
          gap,
          const Text('Ini hanya simulasi. Saldo member asli tetap sama.'),
          gap,
          action(
            'Ya, tukar sekarang',
            error != null
                ? null
                : () {
                    if (page != CleoPage.confirm) return;
                    transactions.add(points);
                    go(CleoPage.success);
                  },
          ),
          TextButton(onPressed: back, child: const Text('Ubah jumlah')),
        ];
      case CleoPage.success:
        return [
          const CleoIcon(CleoIcons.check, size: 58, color: rust),
          gap,
          title('Poin berhasil ditukar'),
          small,
          Text('Potongan belanja ${CleoPoints.value(transactions.last)}'),
          gap,
          CleoBalance(balance),
          gap,
          action('Cek riwayat', () => go(CleoPage.history)),
        ];
      case CleoPage.history:
        return [
          CleoBalance(balance),
          gap,
          title('Riwayat poin'),
          gap,
          for (final n in transactions.reversed)
            item(
              CleoIcons.ticket,
              '−${number(n)} poin',
              'Potongan ${CleoPoints.value(n)}',
            ),
          item(CleoIcons.plus, '+240 poin', 'Belanja di Cleo Mart'),
          item(CleoIcons.gift, '1.000 poin', 'Saldo awal'),
        ];
      case CleoPage.account:
        return [
          title('Rani Putri'),
          gap,
          item(CleoIcons.barcode, 'Kartu member', 'DEMO0024', CleoPage.card),
          item(CleoIcons.mapPin, 'Toko', 'Jam buka', CleoPage.store),
          gap,
          action('Ulangi demo', () {
            transactions.clear();
            qr = false;
            go(CleoPage.home);
          }),
        ];
      case CleoPage.store:
        return [
          item(
            CleoIcons.mapPin,
            'Cleo Mart • Toko contoh',
            'Setiap hari, 08.00–21.00 WITA',
          ),
          item(
            CleoIcons.ticket,
            'Promo member',
            'Lihat syarat promo',
            CleoPage.promo,
          ),
        ];
      case CleoPage.promo:
        return [
          promo,
          gap,
          title('Cara pakai promo'),
          gap,
          const Text(
            'Belanja minimal Rp75.000 di toko contoh. Tunjukkan kartu member sebelum membayar. Promo ini berlaku sekali per member selama demo.',
          ),
          gap,
          action('Tampilkan kartu', () => go(CleoPage.card)),
        ];
      case CleoPage.inbox:
        return [
          item(
            CleoIcons.gift,
            'Poin belanja sudah masuk',
            'Lihat riwayat poin',
            CleoPage.history,
          ),
          item(
            CleoIcons.ticket,
            'Hemat Rp5.000',
            'Lihat promo member',
            CleoPage.promo,
          ),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final home = page == CleoPage.home;
    return PopScope(
      canPop: home,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) back();
      },
      child: Scaffold(
        bottomNavigationBar: tabs.contains(page)
            ? CleoBottomNav(
                items: const [
                  CleoBottomNavItem(icon: CleoIcons.home, label: 'Beranda'),
                  CleoBottomNavItem(icon: CleoIcons.history, label: 'Riwayat'),
                  CleoBottomNavItem(icon: CleoIcons.gift, label: 'Poin'),
                  CleoBottomNavItem(icon: CleoIcons.user, label: 'Akun'),
                ],
                currentIndex: tabs.indexOf(page),
                onTap: (i) => go(tabs[i]),
              )
            : null,
        body: SafeArea(
          child: ListView(
            key: ValueKey(page),
            padding: const EdgeInsets.all(20),
            children: [
              Row(
                children: [
                  if (!home)
                    IconButton(
                      tooltip: 'Kembali',
                      onPressed: back,
                      icon: const CleoIcon(CleoIcons.chevronLeft),
                    ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'CLEO MART   /   DEMO',
                          style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 1.4,
                            color: rust,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        small,
                        Text(
                          const [
                            'Halo, Rani',
                            'Kartu member',
                            'Tukar poin',
                            'Riwayat',
                            'Akun',
                            'Promo',
                            'Toko',
                            'Notifikasi',
                            'Konfirmasi',
                            'Selesai',
                          ][page.index],
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                      ],
                    ),
                  ),
                  if (home)
                    IconButton(
                      tooltip: 'Notifikasi',
                      onPressed: () => go(CleoPage.inbox),
                      icon: const CleoIcon(CleoIcons.bell),
                    ),
                ],
              ),
              gap,
              ...content(),
            ],
          ),
        ),
      ),
    );
  }
}
