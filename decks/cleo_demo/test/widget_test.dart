import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cleo_demo/main.dart';
import 'package:cleo_ui_kit/cleo_ui_kit.dart';

void main() {
  test('full balance and minimum after redemption', () {
    expect(CleoPoints.value(101), 'Rp10.100');
    expect(CleoPoints.value(1240), 'Rp124.000');
    expect(CleoPoints.error(1240, 1240), isNull);
    expect(CleoPoints.error(100, 99), isNotNull);
    expect(CleoPoints.error(100, 0), isNotNull);
  });
  testWidgets('resuming after expiry closes confirmation', (t) async {
    t.view.physicalSize = const Size(390, 844);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    var left = const Duration(hours: 1);
    await t.pumpWidget(
      MaterialApp(
        theme: CleoTheme.light(),
        home: Gate(check: () async => left),
      ),
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Tukar poin'));
    await t.pumpAndSettle();
    await t.ensureVisible(find.text('Lanjut'));
    await t.pumpAndSettle();
    await t.tap(find.text('Lanjut'));
    await t.pumpAndSettle();
    expect(find.text('Ya, tukar sekarang'), findsOneWidget);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    left = Duration.zero;
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await t.pumpAndSettle();
    expect(find.text('Ya, tukar sekarang'), findsNothing);
    expect(find.text('Masa demo telah berakhir'), findsOneWidget);
  });

  for (final page in CleoPage.values) {
    testWidgets('compact $page', (t) async {
      t.view.physicalSize = const Size(320, 680);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(
        MaterialApp(
          theme: CleoTheme.light(),
          home: CleoMember(initial: page),
        ),
      );
      await t.pump(const Duration(milliseconds: 300));
      expect(t.takeException(), isNull);
    });
  }

  for (final seconds in [-1, 0, 10]) {
    testWidgets('window $seconds', (t) async {
      t.view.physicalSize = const Size(390, 844);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(
        MaterialApp(
          theme: CleoTheme.light(),
          home: Gate(check: () async => Duration(seconds: seconds)),
        ),
      );
      await t.pumpAndSettle();
      if (seconds > 0) {
        await t.tap(find.text('Tukar poin'));
        await t.pumpAndSettle();
        for (final value in ['0', '99', '1241', '101', '100']) {
          await t.enterText(find.byType(TextField), value);
          await t.pump();
          expect(
            t
                    .widget<FilledButton>(
                      find.widgetWithText(FilledButton, 'Lanjut'),
                    )
                    .onPressed !=
                null,
            ['100', '101'].contains(value),
          );
        }
        expect(find.text('Rp10.000'), findsOneWidget);
        await t.tap(find.text('Lanjut'));
        await t.pumpAndSettle();
        await t.tap(find.text('Ya, tukar sekarang'));
        await t.pumpAndSettle();
        await t.tap(find.text('Cek riwayat'));
        await t.pumpAndSettle();
        expect(find.text('1.140 poin'), findsOneWidget);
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
