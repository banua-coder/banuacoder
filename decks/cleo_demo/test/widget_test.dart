import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cleo_demo/main.dart';

void main() {
  for (final seconds in [-1, 0, 10]) {
    testWidgets('window $seconds', (t) async {
      t.view.physicalSize = const Size(390, 844);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(
        MaterialApp(
          home: Gate(check: () async => Duration(seconds: seconds)),
        ),
      );
      await t.pumpAndSettle();
      if (seconds > 0) {
        await t.tap(find.text('Tukar poin'));
        await t.pumpAndSettle();
        await t.tap(find.text('Tukar 1.000 poin'));
        await t.pumpAndSettle();
        await t.tap(find.text('Ya, tukar sekarang'));
        await t.pumpAndSettle();
        await t.tap(find.text('Cek riwayat'));
        await t.pumpAndSettle();
        expect(find.text('240 poin'), findsOneWidget);
        await t.pump(const Duration(seconds: 10));
      }
      expect(find.text('Masa demo telah berakhir'), findsOneWidget);
      expect(find.text('+62 877-8480-8269'), findsOneWidget);
    });
  }
  testWidgets('offline fails closed', (t) async {
    await t.pumpWidget(
      MaterialApp(home: Gate(check: () async => throw Exception())),
    );
    await t.pumpAndSettle();
    expect(find.text('Coba lagi'), findsOneWidget);
  });
}
