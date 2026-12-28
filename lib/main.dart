// Aplikasi Akademik Mahasiswa – titik awal aplikasi
// Data kini tersimpan permanen di SQLite (folder services/).
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'screens/dashboard_page.dart';
import 'services/database_helper.dart';

void main() {
  // Android dan iOS memakai sqflite langsung.
  // Windows dan Linux (desktop) memerlukan sqflite versi FFI.
  if (!kIsWeb && (Platform.isWindows || Platform.isLinux)) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  runApp(MyApp(database: DatabaseHelper()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.database});

  /// Satu DatabaseHelper untuk seluruh aplikasi.
  final DatabaseHelper database;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Akademik Mahasiswa',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: DashboardPage(database: database),
    );
  }
}
