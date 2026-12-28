// Uji form mahasiswa (tidak memerlukan database).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aplikasi_akademik/screens/mahasiswa_form_page.dart';

void main() {
  testWidgets('Form menampilkan pesan galat saat kosong',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: MahasiswaFormPage(nimTerdaftar: ['2023001'])),
    );
    await tester.ensureVisible(find.text('Simpan'));
    await tester.tap(find.text('Simpan'));
    await tester.pump();
    expect(find.text('Nama wajib diisi'), findsOneWidget);
    expect(find.text('NIM wajib diisi'), findsOneWidget);
  });

  testWidgets('NIM yang sudah terdaftar ditolak', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: MahasiswaFormPage(nimTerdaftar: ['2023001'])),
    );
    await tester.enterText(find.byType(TextFormField).at(1), '2023001');
    await tester.ensureVisible(find.text('Simpan'));
    await tester.tap(find.text('Simpan'));
    await tester.pump();
    expect(find.text('NIM sudah terdaftar'), findsOneWidget);
  });
}
