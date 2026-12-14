import 'package:drift/drift.dart';

/// PREVIEW (Langkah 7.3 — opsional) — tabel kategori sederhana.
///
/// Ditambahkan sementara agar `seedDefaultCategories` bisa dikompilasi
/// dan diuji di Pertemuan 1. Versi resmi (dengan relasi ke akun &
/// transaksi + foreign key ke workspace) akan dibuat di Pertemuan 3.
class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get workspaceId => text()();
  TextColumn get name => text()();
  TextColumn get type => text()(); // 'expense' | 'income'
  TextColumn get icon => text().nullable()();
  BoolColumn get isSystem => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

