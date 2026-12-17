import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:visitly/data/app_database.dart';
import 'package:visitly/data/sync_controller.dart';

void main() {
  test(
    'a saved visit survives closing and reopening the SQLite database',
    () async {
      final directory = await Directory.systemTemp.createTemp('visitly_test_');
      addTearDown(() => directory.delete(recursive: true));
      final file = File(p.join(directory.path, 'visits.sqlite'));

      var database = AppDatabase.forTesting(NativeDatabase(file));
      await database.saveVisit(
        id: 'visit-1',
        shopName: '  Greenway Market  ',
        outcome: 'Successful',
        note: '  Spoke with owner  ',
        createdAt: DateTime.now(),
      );
      await database.close();

      database = AppDatabase.forTesting(NativeDatabase(file));
      addTearDown(database.close);
      final rows = await database.select(database.fieldVisits).get();
      expect(rows, hasLength(1));
      expect(rows.single.shopName, 'Greenway Market');
      expect(rows.single.note, 'Spoke with owner');
      expect(rows.single.syncStatus, 'pending');
    },
  );

  test(
    'sync failure preserves a visit; retry uses the same idempotent receipt',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await database.saveVisit(
        id: 'stable-visit-id',
        shopName: 'Northside Shop',
        outcome: 'Follow-up required',
        note: null,
        createdAt: DateTime.now(),
      );
      final container = ProviderContainer(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
      );
      addTearDown(container.dispose);
      final controller = container.read(syncControllerProvider.notifier);

      await controller.setSimulateFailures(true);
      await controller.syncPending();
      var visit = (await database.pendingVisits()).single;
      expect(visit.id, 'stable-visit-id');
      expect(visit.syncStatus, 'failed');
      expect(await database.remoteReceiptCount(visit.id), 0);

      await controller.setSimulateFailures(false);
      visit = await (database.select(
        database.fieldVisits,
      )..where((row) => row.id.equals('stable-visit-id'))).getSingle();
      expect(visit.syncStatus, 'synced');
      expect(await database.remoteReceiptCount(visit.id), 1);

      await database.markFailed(visit.id, 'retry test');
      await controller.syncPending();
      expect(await database.remoteReceiptCount(visit.id), 1);
      final finalVisit = await (database.select(
        database.fieldVisits,
      )..where((row) => row.id.equals('stable-visit-id'))).getSingle();
      expect(finalVisit.syncStatus, 'synced');
    },
  );
}
