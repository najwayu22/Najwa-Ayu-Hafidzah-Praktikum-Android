import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:moneytrack/app/app.dart';
import 'package:moneytrack/app/theme/app_colors.dart';

void main() {
  testWidgets('App shell menampilkan 5 tab & bisa berpindah tab',
      (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MoneyTrackApp()));
    await tester.pumpAndSettle();

    // 5 destinasi bottom navigation
    expect(find.byType(NavigationDestination), findsNWidgets(5));
    for (final label in ['Home', 'Transaksi', 'Anggaran', 'Laporan', 'Profil']) {
      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text(label),
        ),
        findsOneWidget,
      );
    }

    // Tab awal = Home
    expect(find.widgetWithText(AppBar, 'Home'), findsOneWidget);

    // Pindah ke tiap tab → AppBar berganti judul
    for (final label in ['Transaksi', 'Anggaran', 'Laporan', 'Profil']) {
      await tester.tap(find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(label),
      ));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppBar, label), findsOneWidget);
    }
  });

  testWidgets('Tema memakai warna primary MoneyTrack', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MoneyTrackApp()));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(NavigationBar));
    expect(Theme.of(context).colorScheme.primary, AppColors.primary);
    expect(Theme.of(context).useMaterial3, isTrue);
  });
}
