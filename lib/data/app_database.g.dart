// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FieldVisitsTable extends FieldVisits
    with TableInfo<$FieldVisitsTable, FieldVisit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FieldVisitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shopNameMeta = const VerificationMeta(
    'shopName',
  );
  @override
  late final GeneratedColumn<String> shopName = GeneratedColumn<String>(
    'shop_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outcomeMeta = const VerificationMeta(
    'outcome',
  );
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
    'outcome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMsMeta = const VerificationMeta(
    'createdAtMs',
  );
  @override
  late final GeneratedColumn<int> createdAtMs = GeneratedColumn<int>(
    'created_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _syncErrorMeta = const VerificationMeta(
    'syncError',
  );
  @override
  late final GeneratedColumn<String> syncError = GeneratedColumn<String>(
    'sync_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMsMeta = const VerificationMeta(
    'syncedAtMs',
  );
  @override
  late final GeneratedColumn<int> syncedAtMs = GeneratedColumn<int>(
    'synced_at_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    shopName,
    outcome,
    note,
    createdAtMs,
    syncStatus,
    syncError,
    syncedAtMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'field_visits';
  @override
  VerificationContext validateIntegrity(
    Insertable<FieldVisit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('shop_name')) {
      context.handle(
        _shopNameMeta,
        shopName.isAcceptableOrUnknown(data['shop_name']!, _shopNameMeta),
      );
    } else if (isInserting) {
      context.missing(_shopNameMeta);
    }
    if (data.containsKey('outcome')) {
      context.handle(
        _outcomeMeta,
        outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta),
      );
    } else if (isInserting) {
      context.missing(_outcomeMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at_ms')) {
      context.handle(
        _createdAtMsMeta,
        createdAtMs.isAcceptableOrUnknown(
          data['created_at_ms']!,
          _createdAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtMsMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('sync_error')) {
      context.handle(
        _syncErrorMeta,
        syncError.isAcceptableOrUnknown(data['sync_error']!, _syncErrorMeta),
      );
    }
    if (data.containsKey('synced_at_ms')) {
      context.handle(
        _syncedAtMsMeta,
        syncedAtMs.isAcceptableOrUnknown(
          data['synced_at_ms']!,
          _syncedAtMsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FieldVisit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FieldVisit(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      shopName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shop_name'],
      )!,
      outcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outcome'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_ms'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      syncError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_error'],
      ),
      syncedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}synced_at_ms'],
      ),
    );
  }

  @override
  $FieldVisitsTable createAlias(String alias) {
    return $FieldVisitsTable(attachedDatabase, alias);
  }
}

class FieldVisit extends DataClass implements Insertable<FieldVisit> {
  final String id;
  final String shopName;
  final String outcome;
  final String? note;
  final int createdAtMs;
  final String syncStatus;
  final String? syncError;
  final int? syncedAtMs;
  const FieldVisit({
    required this.id,
    required this.shopName,
    required this.outcome,
    this.note,
    required this.createdAtMs,
    required this.syncStatus,
    this.syncError,
    this.syncedAtMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['shop_name'] = Variable<String>(shopName);
    map['outcome'] = Variable<String>(outcome);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at_ms'] = Variable<int>(createdAtMs);
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || syncError != null) {
      map['sync_error'] = Variable<String>(syncError);
    }
    if (!nullToAbsent || syncedAtMs != null) {
      map['synced_at_ms'] = Variable<int>(syncedAtMs);
    }
    return map;
  }

  FieldVisitsCompanion toCompanion(bool nullToAbsent) {
    return FieldVisitsCompanion(
      id: Value(id),
      shopName: Value(shopName),
      outcome: Value(outcome),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAtMs: Value(createdAtMs),
      syncStatus: Value(syncStatus),
      syncError: syncError == null && nullToAbsent
          ? const Value.absent()
          : Value(syncError),
      syncedAtMs: syncedAtMs == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAtMs),
    );
  }

  factory FieldVisit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FieldVisit(
      id: serializer.fromJson<String>(json['id']),
      shopName: serializer.fromJson<String>(json['shopName']),
      outcome: serializer.fromJson<String>(json['outcome']),
      note: serializer.fromJson<String?>(json['note']),
      createdAtMs: serializer.fromJson<int>(json['createdAtMs']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      syncError: serializer.fromJson<String?>(json['syncError']),
      syncedAtMs: serializer.fromJson<int?>(json['syncedAtMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'shopName': serializer.toJson<String>(shopName),
      'outcome': serializer.toJson<String>(outcome),
      'note': serializer.toJson<String?>(note),
      'createdAtMs': serializer.toJson<int>(createdAtMs),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'syncError': serializer.toJson<String?>(syncError),
      'syncedAtMs': serializer.toJson<int?>(syncedAtMs),
    };
  }

  FieldVisit copyWith({
    String? id,
    String? shopName,
    String? outcome,
    Value<String?> note = const Value.absent(),
    int? createdAtMs,
    String? syncStatus,
    Value<String?> syncError = const Value.absent(),
    Value<int?> syncedAtMs = const Value.absent(),
  }) => FieldVisit(
    id: id ?? this.id,
    shopName: shopName ?? this.shopName,
    outcome: outcome ?? this.outcome,
    note: note.present ? note.value : this.note,
    createdAtMs: createdAtMs ?? this.createdAtMs,
    syncStatus: syncStatus ?? this.syncStatus,
    syncError: syncError.present ? syncError.value : this.syncError,
    syncedAtMs: syncedAtMs.present ? syncedAtMs.value : this.syncedAtMs,
  );
  FieldVisit copyWithCompanion(FieldVisitsCompanion data) {
    return FieldVisit(
      id: data.id.present ? data.id.value : this.id,
      shopName: data.shopName.present ? data.shopName.value : this.shopName,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      note: data.note.present ? data.note.value : this.note,
      createdAtMs: data.createdAtMs.present
          ? data.createdAtMs.value
          : this.createdAtMs,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      syncError: data.syncError.present ? data.syncError.value : this.syncError,
      syncedAtMs: data.syncedAtMs.present
          ? data.syncedAtMs.value
          : this.syncedAtMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FieldVisit(')
          ..write('id: $id, ')
          ..write('shopName: $shopName, ')
          ..write('outcome: $outcome, ')
          ..write('note: $note, ')
          ..write('createdAtMs: $createdAtMs, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('syncError: $syncError, ')
          ..write('syncedAtMs: $syncedAtMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    shopName,
    outcome,
    note,
    createdAtMs,
    syncStatus,
    syncError,
    syncedAtMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FieldVisit &&
          other.id == this.id &&
          other.shopName == this.shopName &&
          other.outcome == this.outcome &&
          other.note == this.note &&
          other.createdAtMs == this.createdAtMs &&
          other.syncStatus == this.syncStatus &&
          other.syncError == this.syncError &&
          other.syncedAtMs == this.syncedAtMs);
}

class FieldVisitsCompanion extends UpdateCompanion<FieldVisit> {
  final Value<String> id;
  final Value<String> shopName;
  final Value<String> outcome;
  final Value<String?> note;
  final Value<int> createdAtMs;
  final Value<String> syncStatus;
  final Value<String?> syncError;
  final Value<int?> syncedAtMs;
  final Value<int> rowid;
  const FieldVisitsCompanion({
    this.id = const Value.absent(),
    this.shopName = const Value.absent(),
    this.outcome = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAtMs = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.syncError = const Value.absent(),
    this.syncedAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FieldVisitsCompanion.insert({
    required String id,
    required String shopName,
    required String outcome,
    this.note = const Value.absent(),
    required int createdAtMs,
    this.syncStatus = const Value.absent(),
    this.syncError = const Value.absent(),
    this.syncedAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       shopName = Value(shopName),
       outcome = Value(outcome),
       createdAtMs = Value(createdAtMs);
  static Insertable<FieldVisit> custom({
    Expression<String>? id,
    Expression<String>? shopName,
    Expression<String>? outcome,
    Expression<String>? note,
    Expression<int>? createdAtMs,
    Expression<String>? syncStatus,
    Expression<String>? syncError,
    Expression<int>? syncedAtMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (shopName != null) 'shop_name': shopName,
      if (outcome != null) 'outcome': outcome,
      if (note != null) 'note': note,
      if (createdAtMs != null) 'created_at_ms': createdAtMs,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (syncError != null) 'sync_error': syncError,
      if (syncedAtMs != null) 'synced_at_ms': syncedAtMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FieldVisitsCompanion copyWith({
    Value<String>? id,
    Value<String>? shopName,
    Value<String>? outcome,
    Value<String?>? note,
    Value<int>? createdAtMs,
    Value<String>? syncStatus,
    Value<String?>? syncError,
    Value<int?>? syncedAtMs,
    Value<int>? rowid,
  }) {
    return FieldVisitsCompanion(
      id: id ?? this.id,
      shopName: shopName ?? this.shopName,
      outcome: outcome ?? this.outcome,
      note: note ?? this.note,
      createdAtMs: createdAtMs ?? this.createdAtMs,
      syncStatus: syncStatus ?? this.syncStatus,
      syncError: syncError ?? this.syncError,
      syncedAtMs: syncedAtMs ?? this.syncedAtMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (shopName.present) {
      map['shop_name'] = Variable<String>(shopName.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAtMs.present) {
      map['created_at_ms'] = Variable<int>(createdAtMs.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (syncError.present) {
      map['sync_error'] = Variable<String>(syncError.value);
    }
    if (syncedAtMs.present) {
      map['synced_at_ms'] = Variable<int>(syncedAtMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FieldVisitsCompanion(')
          ..write('id: $id, ')
          ..write('shopName: $shopName, ')
          ..write('outcome: $outcome, ')
          ..write('note: $note, ')
          ..write('createdAtMs: $createdAtMs, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('syncError: $syncError, ')
          ..write('syncedAtMs: $syncedAtMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RemoteReceiptsTable extends RemoteReceipts
    with TableInfo<$RemoteReceiptsTable, RemoteReceipt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RemoteReceiptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _visitIdMeta = const VerificationMeta(
    'visitId',
  );
  @override
  late final GeneratedColumn<String> visitId = GeneratedColumn<String>(
    'visit_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receivedAtMsMeta = const VerificationMeta(
    'receivedAtMs',
  );
  @override
  late final GeneratedColumn<int> receivedAtMs = GeneratedColumn<int>(
    'received_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [visitId, receivedAtMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'remote_receipts';
  @override
  VerificationContext validateIntegrity(
    Insertable<RemoteReceipt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('visit_id')) {
      context.handle(
        _visitIdMeta,
        visitId.isAcceptableOrUnknown(data['visit_id']!, _visitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_visitIdMeta);
    }
    if (data.containsKey('received_at_ms')) {
      context.handle(
        _receivedAtMsMeta,
        receivedAtMs.isAcceptableOrUnknown(
          data['received_at_ms']!,
          _receivedAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receivedAtMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {visitId};
  @override
  RemoteReceipt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RemoteReceipt(
      visitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}visit_id'],
      )!,
      receivedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}received_at_ms'],
      )!,
    );
  }

  @override
  $RemoteReceiptsTable createAlias(String alias) {
    return $RemoteReceiptsTable(attachedDatabase, alias);
  }
}

class RemoteReceipt extends DataClass implements Insertable<RemoteReceipt> {
  final String visitId;
  final int receivedAtMs;
  const RemoteReceipt({required this.visitId, required this.receivedAtMs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['visit_id'] = Variable<String>(visitId);
    map['received_at_ms'] = Variable<int>(receivedAtMs);
    return map;
  }

  RemoteReceiptsCompanion toCompanion(bool nullToAbsent) {
    return RemoteReceiptsCompanion(
      visitId: Value(visitId),
      receivedAtMs: Value(receivedAtMs),
    );
  }

  factory RemoteReceipt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RemoteReceipt(
      visitId: serializer.fromJson<String>(json['visitId']),
      receivedAtMs: serializer.fromJson<int>(json['receivedAtMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'visitId': serializer.toJson<String>(visitId),
      'receivedAtMs': serializer.toJson<int>(receivedAtMs),
    };
  }

  RemoteReceipt copyWith({String? visitId, int? receivedAtMs}) => RemoteReceipt(
    visitId: visitId ?? this.visitId,
    receivedAtMs: receivedAtMs ?? this.receivedAtMs,
  );
  RemoteReceipt copyWithCompanion(RemoteReceiptsCompanion data) {
    return RemoteReceipt(
      visitId: data.visitId.present ? data.visitId.value : this.visitId,
      receivedAtMs: data.receivedAtMs.present
          ? data.receivedAtMs.value
          : this.receivedAtMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RemoteReceipt(')
          ..write('visitId: $visitId, ')
          ..write('receivedAtMs: $receivedAtMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(visitId, receivedAtMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RemoteReceipt &&
          other.visitId == this.visitId &&
          other.receivedAtMs == this.receivedAtMs);
}

class RemoteReceiptsCompanion extends UpdateCompanion<RemoteReceipt> {
  final Value<String> visitId;
  final Value<int> receivedAtMs;
  final Value<int> rowid;
  const RemoteReceiptsCompanion({
    this.visitId = const Value.absent(),
    this.receivedAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RemoteReceiptsCompanion.insert({
    required String visitId,
    required int receivedAtMs,
    this.rowid = const Value.absent(),
  }) : visitId = Value(visitId),
       receivedAtMs = Value(receivedAtMs);
  static Insertable<RemoteReceipt> custom({
    Expression<String>? visitId,
    Expression<int>? receivedAtMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (visitId != null) 'visit_id': visitId,
      if (receivedAtMs != null) 'received_at_ms': receivedAtMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RemoteReceiptsCompanion copyWith({
    Value<String>? visitId,
    Value<int>? receivedAtMs,
    Value<int>? rowid,
  }) {
    return RemoteReceiptsCompanion(
      visitId: visitId ?? this.visitId,
      receivedAtMs: receivedAtMs ?? this.receivedAtMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (visitId.present) {
      map['visit_id'] = Variable<String>(visitId.value);
    }
    if (receivedAtMs.present) {
      map['received_at_ms'] = Variable<int>(receivedAtMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemoteReceiptsCompanion(')
          ..write('visitId: $visitId, ')
          ..write('receivedAtMs: $receivedAtMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FieldVisitsTable fieldVisits = $FieldVisitsTable(this);
  late final $RemoteReceiptsTable remoteReceipts = $RemoteReceiptsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    fieldVisits,
    remoteReceipts,
  ];
}

typedef $$FieldVisitsTableCreateCompanionBuilder =
    FieldVisitsCompanion Function({
      required String id,
      required String shopName,
      required String outcome,
      Value<String?> note,
      required int createdAtMs,
      Value<String> syncStatus,
      Value<String?> syncError,
      Value<int?> syncedAtMs,
      Value<int> rowid,
    });
typedef $$FieldVisitsTableUpdateCompanionBuilder =
    FieldVisitsCompanion Function({
      Value<String> id,
      Value<String> shopName,
      Value<String> outcome,
      Value<String?> note,
      Value<int> createdAtMs,
      Value<String> syncStatus,
      Value<String?> syncError,
      Value<int?> syncedAtMs,
      Value<int> rowid,
    });

class $$FieldVisitsTableFilterComposer
    extends Composer<_$AppDatabase, $FieldVisitsTable> {
  $$FieldVisitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shopName => $composableBuilder(
    column: $table.shopName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtMs => $composableBuilder(
    column: $table.createdAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncError => $composableBuilder(
    column: $table.syncError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncedAtMs => $composableBuilder(
    column: $table.syncedAtMs,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FieldVisitsTableOrderingComposer
    extends Composer<_$AppDatabase, $FieldVisitsTable> {
  $$FieldVisitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shopName => $composableBuilder(
    column: $table.shopName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtMs => $composableBuilder(
    column: $table.createdAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncError => $composableBuilder(
    column: $table.syncError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncedAtMs => $composableBuilder(
    column: $table.syncedAtMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FieldVisitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FieldVisitsTable> {
  $$FieldVisitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get shopName =>
      $composableBuilder(column: $table.shopName, builder: (column) => column);

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAtMs => $composableBuilder(
    column: $table.createdAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncError =>
      $composableBuilder(column: $table.syncError, builder: (column) => column);

  GeneratedColumn<int> get syncedAtMs => $composableBuilder(
    column: $table.syncedAtMs,
    builder: (column) => column,
  );
}

class $$FieldVisitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FieldVisitsTable,
          FieldVisit,
          $$FieldVisitsTableFilterComposer,
          $$FieldVisitsTableOrderingComposer,
          $$FieldVisitsTableAnnotationComposer,
          $$FieldVisitsTableCreateCompanionBuilder,
          $$FieldVisitsTableUpdateCompanionBuilder,
          (
            FieldVisit,
            BaseReferences<_$AppDatabase, $FieldVisitsTable, FieldVisit>,
          ),
          FieldVisit,
          PrefetchHooks Function()
        > {
  $$FieldVisitsTableTableManager(_$AppDatabase db, $FieldVisitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FieldVisitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FieldVisitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FieldVisitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> shopName = const Value.absent(),
                Value<String> outcome = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAtMs = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String?> syncError = const Value.absent(),
                Value<int?> syncedAtMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FieldVisitsCompanion(
                id: id,
                shopName: shopName,
                outcome: outcome,
                note: note,
                createdAtMs: createdAtMs,
                syncStatus: syncStatus,
                syncError: syncError,
                syncedAtMs: syncedAtMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String shopName,
                required String outcome,
                Value<String?> note = const Value.absent(),
                required int createdAtMs,
                Value<String> syncStatus = const Value.absent(),
                Value<String?> syncError = const Value.absent(),
                Value<int?> syncedAtMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FieldVisitsCompanion.insert(
                id: id,
                shopName: shopName,
                outcome: outcome,
                note: note,
                createdAtMs: createdAtMs,
                syncStatus: syncStatus,
                syncError: syncError,
                syncedAtMs: syncedAtMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FieldVisitsTable, FieldVisit>(table),
                  BaseReferences<_$AppDatabase, $FieldVisitsTable, FieldVisit>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FieldVisitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FieldVisitsTable,
      FieldVisit,
      $$FieldVisitsTableFilterComposer,
      $$FieldVisitsTableOrderingComposer,
      $$FieldVisitsTableAnnotationComposer,
      $$FieldVisitsTableCreateCompanionBuilder,
      $$FieldVisitsTableUpdateCompanionBuilder,
      (
        FieldVisit,
        BaseReferences<_$AppDatabase, $FieldVisitsTable, FieldVisit>,
      ),
      FieldVisit,
      PrefetchHooks Function()
    >;
typedef $$RemoteReceiptsTableCreateCompanionBuilder =
    RemoteReceiptsCompanion Function({
      required String visitId,
      required int receivedAtMs,
      Value<int> rowid,
    });
typedef $$RemoteReceiptsTableUpdateCompanionBuilder =
    RemoteReceiptsCompanion Function({
      Value<String> visitId,
      Value<int> receivedAtMs,
      Value<int> rowid,
    });

class $$RemoteReceiptsTableFilterComposer
    extends Composer<_$AppDatabase, $RemoteReceiptsTable> {
  $$RemoteReceiptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get visitId => $composableBuilder(
    column: $table.visitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get receivedAtMs => $composableBuilder(
    column: $table.receivedAtMs,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RemoteReceiptsTableOrderingComposer
    extends Composer<_$AppDatabase, $RemoteReceiptsTable> {
  $$RemoteReceiptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get visitId => $composableBuilder(
    column: $table.visitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get receivedAtMs => $composableBuilder(
    column: $table.receivedAtMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RemoteReceiptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RemoteReceiptsTable> {
  $$RemoteReceiptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get visitId =>
      $composableBuilder(column: $table.visitId, builder: (column) => column);

  GeneratedColumn<int> get receivedAtMs => $composableBuilder(
    column: $table.receivedAtMs,
    builder: (column) => column,
  );
}

class $$RemoteReceiptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RemoteReceiptsTable,
          RemoteReceipt,
          $$RemoteReceiptsTableFilterComposer,
          $$RemoteReceiptsTableOrderingComposer,
          $$RemoteReceiptsTableAnnotationComposer,
          $$RemoteReceiptsTableCreateCompanionBuilder,
          $$RemoteReceiptsTableUpdateCompanionBuilder,
          (
            RemoteReceipt,
            BaseReferences<_$AppDatabase, $RemoteReceiptsTable, RemoteReceipt>,
          ),
          RemoteReceipt,
          PrefetchHooks Function()
        > {
  $$RemoteReceiptsTableTableManager(
    _$AppDatabase db,
    $RemoteReceiptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RemoteReceiptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RemoteReceiptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RemoteReceiptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> visitId = const Value.absent(),
                Value<int> receivedAtMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RemoteReceiptsCompanion(
                visitId: visitId,
                receivedAtMs: receivedAtMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String visitId,
                required int receivedAtMs,
                Value<int> rowid = const Value.absent(),
              }) => RemoteReceiptsCompanion.insert(
                visitId: visitId,
                receivedAtMs: receivedAtMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RemoteReceiptsTable, RemoteReceipt>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RemoteReceiptsTable,
                    RemoteReceipt
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RemoteReceiptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RemoteReceiptsTable,
      RemoteReceipt,
      $$RemoteReceiptsTableFilterComposer,
      $$RemoteReceiptsTableOrderingComposer,
      $$RemoteReceiptsTableAnnotationComposer,
      $$RemoteReceiptsTableCreateCompanionBuilder,
      $$RemoteReceiptsTableUpdateCompanionBuilder,
      (
        RemoteReceipt,
        BaseReferences<_$AppDatabase, $RemoteReceiptsTable, RemoteReceipt>,
      ),
      RemoteReceipt,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FieldVisitsTableTableManager get fieldVisits =>
      $$FieldVisitsTableTableManager(_db, _db.fieldVisits);
  $$RemoteReceiptsTableTableManager get remoteReceipts =>
      $$RemoteReceiptsTableTableManager(_db, _db.remoteReceipts);
}
