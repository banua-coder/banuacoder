import 'package:material_ui/material_ui.dart';

const ink = Color(0xff352018),
    honey = Color(0xffffcf79),
    rust = Color(0xff96401e);
ThemeData memberTheme() => ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: rust, primary: rust),
  scaffoldBackgroundColor: const Color(0xfffff8ef),
  fontFamily: 'Roboto',
);

class Member extends StatefulWidget {
  final int initial;
  const Member({super.key, this.initial = 0});
  @override
  State<Member> createState() => _MemberState();
}

class _MemberState extends State<Member> {
  late int page = widget.initial;
  late bool claimed = widget.initial == 2;
  bool confirm = false;
  String get points => claimed ? '240' : '1.240';
  Widget title(String text, [double size = 26, Color color = ink]) => Text(
    text,
    style: TextStyle(
      fontSize: size,
      fontWeight: FontWeight.w800,
      letterSpacing: -.45,
      color: color,
      height: 1.2,
    ),
  );
  Widget row(IconData icon, String label, String value) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, color: rust),
    title: Text(label),
    trailing: title(value, 16),
  );
  Widget card(List<Widget> children, {Color color = Colors.white}) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(22),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: children,
    ),
  );
  void go(int index) => setState(() {
    page = index;
    confirm = false;
  });
  @override
  Widget build(BuildContext context) => Scaffold(
    bottomNavigationBar: NavigationBar(
      selectedIndex: page,
      onDestinationSelected: go,
      backgroundColor: Colors.white,
      indicatorColor: honey,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.wallet_outlined),
          label: 'Kartu',
        ),
        NavigationDestination(icon: Icon(Icons.redeem), label: 'Hadiah'),
        NavigationDestination(icon: Icon(Icons.history), label: 'Riwayat'),
      ],
    ),
    body: SafeArea(
      child: ListView(
        key: ValueKey(page),
        padding: const EdgeInsets.all(22),
        children: [
          Row(
            children: [
              Expanded(child: title('Cleo Mart', 23)),
              const Text(
                'DEMO  /  PALU',
                style: TextStyle(
                  letterSpacing: 1,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 26),
          if (page == 0) ...[
            title('Halo, Rani!'),
            const SizedBox(height: 16),
            card([
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        title('MEMBER   /   GOLD', 12, honey),
                        const SizedBox(height: 16),
                        title(claimed ? '240' : '1.240', 44, Colors.white),
                        title('poin tersedia', 15, Colors.white),
                      ],
                    ),
                  ),
                  Image.asset('mascot.png', width: 90),
                ],
              ),
              const Divider(color: honey),
              title('Rani Putri    •    0024', 16, honey),
            ], color: ink),
            const SizedBox(height: 14),
            card([
              SizedBox(
                height: 54,
                child: Row(
                  children: [
                    for (int i = 0; i < 95; i++)
                      Expanded(
                        flex: (i * i % 7) + 1,
                        child: ColoredBox(
                          color: i.isEven ? ink : Colors.white,
                          child: const SizedBox.expand(),
                        ),
                      ),
                  ],
                ),
              ),
              const Center(
                child: Text('Kartu simulasi • Tidak berlaku di kasir'),
              ),
            ]),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: () => go(1),
              icon: const Icon(Icons.redeem),
              label: Text(claimed ? 'Lihat voucher' : 'Tukar poin'),
            ),
          ] else if (page == 1) ...[
            title('Hadiah saya'),
            const SizedBox(height: 10),
            Text('Saldo saat ini  •  $points poin'),
            const SizedBox(height: 22),
            card([
              const Icon(Icons.local_offer_outlined, size: 36, color: ink),
              title('Voucher belanja', 19),
              title('Rp10.000', 40),
              const Divider(color: ink),
              Text(
                claimed
                    ? 'Tersimpan  •  DEMO-0024'
                    : '1.000 poin  •  Satu kali penukaran',
              ),
              const Text(
                'Contoh untuk simulasi. Voucher ini tidak dapat digunakan di toko.',
              ),
            ], color: honey),
            const SizedBox(height: 20),
            if (confirm) ...[
              title('Tukar 1.000 poin?', 22),
              const Text('Sisa saldo setelah ditukar  •  240 poin'),
              const SizedBox(height: 12),
            ],
            FilledButton(
              onPressed: () {
                if (claimed) {
                  go(2);
                  return;
                }
                setState(() {
                  if (confirm) {
                    claimed = true;
                    confirm = false;
                  } else {
                    confirm = true;
                  }
                });
              },
              child: Text(
                claimed
                    ? 'Cek riwayat'
                    : confirm
                    ? 'Ya, tukar sekarang'
                    : 'Tukar 1.000 poin',
              ),
            ),
            if (confirm)
              TextButton(onPressed: () => go(1), child: const Text('Batal')),
          ] else ...[
            title('Riwayat poin'),
            const SizedBox(height: 22),
            card([
              title('Saldo akhir', 16),
              title('$points poin', 35),
              const Divider(),
              if (claimed) row(Icons.redeem, 'Voucher belanja', '−1.000'),
              row(Icons.shopping_bag_outlined, 'Belanja hari ini', '+240'),
              row(Icons.wallet_outlined, 'Saldo awal', '1.000'),
            ]),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () => setState(() {
                claimed = false;
                page = 0;
              }),
              child: const Text('Ulangi simulasi'),
            ),
          ],
          const SizedBox(height: 18),
          const Center(
            child: Text(
              'Data contoh  •  Banua Coder',
              style: TextStyle(color: rust, fontSize: 13),
            ),
          ),
        ],
      ),
    ),
  );
}
