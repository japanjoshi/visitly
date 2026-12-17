import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final fakeSyncServiceProvider = Provider<FakeSyncService>((ref) {
  return FakeSyncService(ref.watch(appDatabaseProvider));
});

final syncControllerProvider = NotifierProvider<SyncController, SyncState>(
  SyncController.new,
);

class SyncState {
  const SyncState({this.isSyncing = false, this.simulateFailures = false});

  final bool isSyncing;
  final bool simulateFailures;

  SyncState copyWith({bool? isSyncing, bool? simulateFailures}) => SyncState(
    isSyncing: isSyncing ?? this.isSyncing,
    simulateFailures: simulateFailures ?? this.simulateFailures,
  );
}

class SyncController extends Notifier<SyncState> {
  bool _syncAgain = false;

  @override
  SyncState build() => const SyncState();

  Future<void> initialize() async {
    final database = ref.read(appDatabaseProvider);
    await database.recoverInterruptedSyncs();
    await syncPending();
  }

  Future<void> setSimulateFailures(bool value) async {
    state = state.copyWith(simulateFailures: value);
    if (!value) await syncPending();
  }

  Future<void> syncPending() async {
    if (state.isSyncing) {
      _syncAgain = true;
      return;
    }
    state = state.copyWith(isSyncing: true);
    final database = ref.read(appDatabaseProvider);
    final service = ref.read(fakeSyncServiceProvider);
    try {
      final queue = await database.pendingVisits();
      for (final visit in queue) {
        await database.markSyncing(visit.id);
        try {
          await service.sendVisit(
            visit,
            simulateFailure: state.simulateFailures,
          );
          await database.markSynced(visit.id, DateTime.now());
        } on Object catch (error) {
          await database.markFailed(visit.id, _friendlyError(error));
        }
      }
    } finally {
      state = state.copyWith(isSyncing: false);
      if (_syncAgain) {
        _syncAgain = false;
        await syncPending();
      }
    }
  }

  String _friendlyError(Object error) =>
      error is SyncUnavailable ? error.message : 'Could not sync. Try again.';
}

class SyncUnavailable implements Exception {
  const SyncUnavailable(this.message);
  final String message;
}

class FakeSyncService {
  FakeSyncService(this._database);

  final AppDatabase _database;

  Future<void> sendVisit(
    FieldVisit visit, {
    required bool simulateFailure,
  }) async {
    // Keep the state transition visible during a demo without delaying local saves.
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (simulateFailure) {
      throw const SyncUnavailable(
        'Demo server unavailable. Your visit is safe.',
      );
    }

    // The visit UUID is the idempotency key: retries update the same receipt row.
    await _database
        .into(_database.remoteReceipts)
        .insertOnConflictUpdate(
          RemoteReceiptsCompanion.insert(
            visitId: visit.id,
            receivedAtMs: DateTime.now().toUtc().millisecondsSinceEpoch,
          ),
        );
  }
}
