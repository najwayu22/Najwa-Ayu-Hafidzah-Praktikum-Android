import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneytrack/core/database/app_database.dart';
import 'package:moneytrack/core/database/seed.dart';

/// Unit test database memakai SQLite in-memory
/// (`AppDatabase.forTesting`) — tanpa emulator.
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  test('insert & query profile + workspace', () async {
    await db.into(db.appProfiles).insert(AppProfilesCompanion.insert(
          id: 'p1',
          displayName: 'Test User',
          createdAt: DateTime(2026, 12, 12),
        ));
    await db.into(db.workspaces).insert(WorkspacesCompanion.insert(
          id: 'w1',
          name: 'Personal',
          type: 'personal',
          ownerProfileId: 'p1',
          createdAt: DateTime(2026, 12, 12),
        ));

    final profile = await db.select(db.appProfiles).getSingle();
    final ws = await db.select(db.workspaces).getSingle();

    expect(profile.displayName, 'Test User');
    expect(profile.pinHash, isNull); // PIN boleh kosong
    expect(ws.currencyCode, 'IDR'); // default currency
  });

  test('displayName kosong ditolak (withLength min 1)', () async {
    expect(
      () => db.into(db.appProfiles).insert(AppProfilesCompanion.insert(
            id: 'p2',
            displayName: '',
            createdAt: DateTime.now(),
          )),
      throwsA(isA<InvalidDataException>()),
    );
  });

  test('reactive stream memancarkan data baru', () async {
    final stream = db.select(db.appProfiles).watch();
    final expectation = expectLater(
      stream.map((rows) => rows.length),
      emitsInOrder([0, 1]),
    );
    await db.into(db.appProfiles).insert(AppProfilesCompanion.insert(
          id: 'p3',
          displayName: 'Stream',
          createdAt: DateTime.now(),
        ));
    await expectation;
  });

  test('PRAGMA foreign_keys aktif', () async {
    final row = await db.customSelect('PRAGMA foreign_keys').getSingle();
    expect(row.data.values.first, 1);
  });

  test('seedDefaultCategories membuat 13 kategori bawaan', () async {
    final count = await db.transaction(() => seedDefaultCategories(db, 'w1'));
    final cats = await db.select(db.categories).get();

    expect(count, defaultCategoryCount);
    expect(cats.length, 13);
    expect(cats.where((c) => c.type == 'expense').length, 8);
    expect(cats.where((c) => c.type == 'income').length, 5);
    expect(cats.every((c) => c.isSystem), isTrue);
    expect(cats.every((c) => c.workspaceId == 'w1'), isTrue);
  });
}

