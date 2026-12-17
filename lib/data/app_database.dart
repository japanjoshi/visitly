import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class FieldVisits extends Table {
  TextColumn get id => text()();
  TextColumn get shopName => text().withLength(min: 1, max: 100)();
  TextColumn get outcome => text()();
  TextColumn get note => text().nullable()();
  IntColumn get createdAtMs => integer()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  TextColumn get syncError => text().nullable()();
  IntColumn get syncedAtMs => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class RemoteReceipts extends Table {
  TextColumn get visitId => text()();
  IntColumn get receivedAtMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => {visitId};
}

@DriftDatabase(tables: [FieldVisits, RemoteReceipts])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  Stream<List<FieldVisit>> watchToday() {
    final now = DateTime.now();
    final start = DateTime(
      now.year,
      now.month,
      now.day,
    ).toUtc().millisecondsSinceEpoch;
    final end = DateTime(
      now.year,
      now.month,
      now.day + 1,
    ).toUtc().millisecondsSinceEpoch;
    return (select(fieldVisits)
          ..where(
            (visit) =>
                visit.createdAtMs.isBiggerOrEqualValue(start) &
                visit.createdAtMs.isSmallerThanValue(end),
          )
          ..orderBy([(visit) => OrderingTerm.desc(visit.createdAtMs)]))
        .watch();
  }

  Future<List<FieldVisit>> pendingVisits() =>
      (select(fieldVisits)
            ..where(
              (visit) =>
                  visit.syncStatus.equals('pending') |
                  visit.syncStatus.equals('failed'),
            )
            ..orderBy([(visit) => OrderingTerm.asc(visit.createdAtMs)]))
          .get();

  Future<void> saveVisit({
    required String id,
    required String shopName,
    required String outcome,
    required String? note,
    required DateTime createdAt,
  }) async {
    await into(fieldVisits).insert(
      FieldVisitsCompanion.insert(
        id: id,
        shopName: shopName.trim(),
        outcome: outcome,
        note: Value(note?.trim().isEmpty == true ? null : note?.trim()),
        createdAtMs: createdAt.toUtc().millisecondsSinceEpoch,
      ),
    );
  }

  Future<void> markSyncing(String id) async {
    await (update(fieldVisits)..where((visit) => visit.id.equals(id))).write(
      const FieldVisitsCompanion(
        syncStatus: Value('syncing'),
        syncError: Value(null),
      ),
    );
  }

  Future<void> markFailed(String id, String message) async {
    await (update(fieldVisits)..where((visit) => visit.id.equals(id))).write(
      FieldVisitsCompanion(
        syncStatus: const Value('failed'),
        syncError: Value(message),
      ),
    );
  }

  Future<void> markSynced(String id, DateTime at) async {
    await (update(fieldVisits)..where((visit) => visit.id.equals(id))).write(
      FieldVisitsCompanion(
        syncStatus: const Value('synced'),
        syncError: const Value(null),
        syncedAtMs: Value(at.toUtc().millisecondsSinceEpoch),
      ),
    );
  }

  Future<void> recoverInterruptedSyncs() async {
    await (update(fieldVisits)
          ..where((visit) => visit.syncStatus.equals('syncing')))
        .write(const FieldVisitsCompanion(syncStatus: Value('pending')));
  }

  Future<int> remoteReceiptCount(String visitId) async =>
      (select(remoteReceipts)
            ..where((receipt) => receipt.visitId.equals(visitId)))
          .get()
          .then((rows) => rows.length);
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, 'visitly.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
