// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ujian_praktik/main.dart';

void main() {
  testWidgets('halaman awal membuka daftar pengeluaran', (tester) async {
    await tester.pumpWidget(const ExpenseApp());

    expect(find.text('NIM 20240801184'), findsOneWidget);
    expect(find.text('Mulai pencatatan'), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('start-recording-button')));
    await tester.tap(find.byKey(const Key('start-recording-button')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('expense-home-page')), findsOneWidget);
    expect(find.text('Total Pengeluaran'), findsOneWidget);
    expect(find.text('Ringkasan • NIM 20240801184'), findsOneWidget);

    await tester.tap(find.byKey(const Key('theme-toggle-button')));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
  });

  testWidgets('form memvalidasi dan menyimpan pengeluaran', (tester) async {
    await tester.pumpWidget(const ExpenseApp());
    await tester.ensureVisible(find.byKey(const Key('start-recording-button')));
    await tester.tap(find.byKey(const Key('start-recording-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tambah'));
    await tester.pumpAndSettle();

    expect(find.text('Tambah pengeluaran'), findsOneWidget);
    expect(find.byKey(const Key('expense-home-page')), findsNothing);
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(find.byKey(const Key('save-expense-button')));
    await tester.pumpAndSettle();
    expect(find.text('Nama pengeluaran wajib diisi.'), findsOneWidget);
    expect(find.text('Masukkan nominal lebih dari 0.'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('expense-name-field')),
      'Makan siang',
    );
    await tester.enterText(
      find.byKey(const Key('expense-amount-field')),
      '25000',
    );
    await tester.tap(find.byKey(const Key('save-expense-button')));
    await tester.pumpAndSettle();

    expect(find.text('Makan siang'), findsOneWidget);
    expect(find.text('Rp 25.000'), findsOneWidget);
  });

  testWidgets('detail pengeluaran dan laporan dapat dibuka', (tester) async {
    await tester.pumpWidget(const ExpenseApp());
    await tester.ensureVisible(find.byKey(const Key('start-recording-button')));
    await tester.tap(find.byKey(const Key('start-recording-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tambah'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('expense-name-field')),
      'Ongkos',
    );
    await tester.enterText(
      find.byKey(const Key('expense-amount-field')),
      '10000',
    );
    await tester.tap(find.byKey(const Key('save-expense-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ongkos'));
    await tester.pumpAndSettle();
    expect(find.text('Detail pengeluaran'), findsOneWidget);
    expect(find.text('Ongkos'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laporan'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('report-settings-page')), findsOneWidget);
    expect(find.text('Profil mahasiswa'), findsOneWidget);
  });
}
