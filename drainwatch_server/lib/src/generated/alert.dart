/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import 'alert_severity.dart' as _iqxe8ntr;
import 'alert_status.dart' as _icv0cc08;

/// An inspection alert generated when visible condition signals deteriorate or warrant review.
abstract class Alert implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Alert._({
    this.id,
    required this.drainPointId,
    this.observationId,
    this.analysisId,
    required this.title,
    required this.summary,
    required this.severity,
    required this.status,
    required this.reasonCode,
    required this.isSimulated,
    required this.createdAt,
    required this.updatedAt,
    this.resolvedAt,
    this.resolvedByUserId,
  });

  factory Alert({
    int? id,
    required int drainPointId,
    int? observationId,
    int? analysisId,
    required String title,
    required String summary,
    required _iqxe8ntr.AlertSeverity severity,
    required _icv0cc08.AlertStatus status,
    required String reasonCode,
    required bool isSimulated,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? resolvedAt,
    String? resolvedByUserId,
  }) = _AlertImpl;

  factory Alert.fromJson(Map<String, dynamic> jsonSerialization) {
    return Alert(
      id: jsonSerialization['id'] as int?,
      drainPointId: jsonSerialization['drainPointId'] as int,
      observationId: jsonSerialization['observationId'] as int?,
      analysisId: jsonSerialization['analysisId'] as int?,
      title: jsonSerialization['title'] as String,
      summary: jsonSerialization['summary'] as String,
      severity: _iqxe8ntr.AlertSeverity.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      status: _icv0cc08.AlertStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      reasonCode: jsonSerialization['reasonCode'] as String,
      isSimulated: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulated'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
      resolvedByUserId: jsonSerialization['resolvedByUserId'] as String?,
    );
  }

  static final t = AlertTable();

  static const db = AlertRepository._();

  @override
  int? id;

  int drainPointId;

  int? observationId;

  int? analysisId;

  String title;

  String summary;

  _iqxe8ntr.AlertSeverity severity;

  _icv0cc08.AlertStatus status;

  String reasonCode;

  bool isSimulated;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? resolvedAt;

  String? resolvedByUserId;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Alert]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Alert copyWith({
    int? id,
    int? drainPointId,
    int? observationId,
    int? analysisId,
    String? title,
    String? summary,
    _iqxe8ntr.AlertSeverity? severity,
    _icv0cc08.AlertStatus? status,
    String? reasonCode,
    bool? isSimulated,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
    String? resolvedByUserId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Alert',
      if (id != null) 'id': id,
      'drainPointId': drainPointId,
      if (observationId != null) 'observationId': observationId,
      if (analysisId != null) 'analysisId': analysisId,
      'title': title,
      'summary': summary,
      'severity': severity.toJson(),
      'status': status.toJson(),
      'reasonCode': reasonCode,
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (resolvedByUserId != null) 'resolvedByUserId': resolvedByUserId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Alert',
      if (id != null) 'id': id,
      'drainPointId': drainPointId,
      if (observationId != null) 'observationId': observationId,
      if (analysisId != null) 'analysisId': analysisId,
      'title': title,
      'summary': summary,
      'severity': severity.toJson(),
      'status': status.toJson(),
      'reasonCode': reasonCode,
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (resolvedByUserId != null) 'resolvedByUserId': resolvedByUserId,
    };
  }

  static AlertInclude include() {
    return AlertInclude._();
  }

  static AlertIncludeList includeList({
    _is.WhereExpressionBuilder<AlertTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AlertTable>? orderBy,
    _is.OrderByListBuilder<AlertTable>? orderByList,
    AlertInclude? include,
  }) {
    return AlertIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Alert.t),
      orderByList: orderByList?.call(Alert.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AlertImpl extends Alert {
  _AlertImpl({
    int? id,
    required int drainPointId,
    int? observationId,
    int? analysisId,
    required String title,
    required String summary,
    required _iqxe8ntr.AlertSeverity severity,
    required _icv0cc08.AlertStatus status,
    required String reasonCode,
    required bool isSimulated,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? resolvedAt,
    String? resolvedByUserId,
  }) : super._(
         id: id,
         drainPointId: drainPointId,
         observationId: observationId,
         analysisId: analysisId,
         title: title,
         summary: summary,
         severity: severity,
         status: status,
         reasonCode: reasonCode,
         isSimulated: isSimulated,
         createdAt: createdAt,
         updatedAt: updatedAt,
         resolvedAt: resolvedAt,
         resolvedByUserId: resolvedByUserId,
       );

  /// Returns a shallow copy of this [Alert]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Alert copyWith({
    Object? id = _Undefined,
    int? drainPointId,
    Object? observationId = _Undefined,
    Object? analysisId = _Undefined,
    String? title,
    String? summary,
    _iqxe8ntr.AlertSeverity? severity,
    _icv0cc08.AlertStatus? status,
    String? reasonCode,
    bool? isSimulated,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
    Object? resolvedByUserId = _Undefined,
  }) {
    return Alert(
      id: id is int? ? id : this.id,
      drainPointId: drainPointId ?? this.drainPointId,
      observationId: observationId is int? ? observationId : this.observationId,
      analysisId: analysisId is int? ? analysisId : this.analysisId,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      severity: severity ?? this.severity,
      status: status ?? this.status,
      reasonCode: reasonCode ?? this.reasonCode,
      isSimulated: isSimulated ?? this.isSimulated,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      resolvedByUserId: resolvedByUserId is String?
          ? resolvedByUserId
          : this.resolvedByUserId,
    );
  }
}

class AlertUpdateTable extends _is.UpdateTable<AlertTable> {
  AlertUpdateTable(super.table);

  _is.ColumnValue<int, int> drainPointId(int value) => _is.ColumnValue(
    table.drainPointId,
    value,
  );

  _is.ColumnValue<int, int> observationId(int? value) => _is.ColumnValue(
    table.observationId,
    value,
  );

  _is.ColumnValue<int, int> analysisId(int? value) => _is.ColumnValue(
    table.analysisId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<_iqxe8ntr.AlertSeverity, _iqxe8ntr.AlertSeverity> severity(
    _iqxe8ntr.AlertSeverity value,
  ) => _is.ColumnValue(
    table.severity,
    value,
  );

  _is.ColumnValue<_icv0cc08.AlertStatus, _icv0cc08.AlertStatus> status(
    _icv0cc08.AlertStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> reasonCode(String value) => _is.ColumnValue(
    table.reasonCode,
    value,
  );

  _is.ColumnValue<bool, bool> isSimulated(bool value) => _is.ColumnValue(
    table.isSimulated,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );

  _is.ColumnValue<String, String> resolvedByUserId(String? value) =>
      _is.ColumnValue(
        table.resolvedByUserId,
        value,
      );
}

class AlertTable extends _is.Table<int?> {
  AlertTable({super.tableRelation}) : super(tableName: 'alert') {
    updateTable = AlertUpdateTable(this);
    drainPointId = _is.ColumnInt(
      'drainPointId',
      this,
    );
    observationId = _is.ColumnInt(
      'observationId',
      this,
    );
    analysisId = _is.ColumnInt(
      'analysisId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    severity = _is.ColumnEnum(
      'severity',
      this,
      _is.EnumSerialization.byName,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    reasonCode = _is.ColumnString(
      'reasonCode',
      this,
    );
    isSimulated = _is.ColumnBool(
      'isSimulated',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
    resolvedByUserId = _is.ColumnString(
      'resolvedByUserId',
      this,
    );
  }

  late final AlertUpdateTable updateTable;

  late final _is.ColumnInt drainPointId;

  late final _is.ColumnInt observationId;

  late final _is.ColumnInt analysisId;

  late final _is.ColumnString title;

  late final _is.ColumnString summary;

  late final _is.ColumnEnum<_iqxe8ntr.AlertSeverity> severity;

  late final _is.ColumnEnum<_icv0cc08.AlertStatus> status;

  late final _is.ColumnString reasonCode;

  late final _is.ColumnBool isSimulated;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  late final _is.ColumnDateTime resolvedAt;

  late final _is.ColumnString resolvedByUserId;

  @override
  List<_is.Column> get columns => [
    id,
    drainPointId,
    observationId,
    analysisId,
    title,
    summary,
    severity,
    status,
    reasonCode,
    isSimulated,
    createdAt,
    updatedAt,
    resolvedAt,
    resolvedByUserId,
  ];
}

class AlertInclude extends _is.IncludeObject {
  AlertInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Alert.t;
}

class AlertIncludeList extends _is.IncludeList {
  AlertIncludeList._({
    _is.WhereExpressionBuilder<AlertTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Alert.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Alert.t;
}

class AlertRepository {
  const AlertRepository._();

  /// Returns a list of [Alert]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Alert>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AlertTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AlertTable>? orderBy,
    _is.OrderByListBuilder<AlertTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Alert>(
      where: where?.call(Alert.t),
      orderBy: orderBy?.call(Alert.t),
      orderByList: orderByList?.call(Alert.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Alert]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Alert.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Alert>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AlertTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AlertTable>? orderBy,
    _is.OrderByListBuilder<AlertTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Alert>(
      where: where?.call(Alert.t),
      orderBy: orderBy?.call(Alert.t),
      orderByList: orderByList?.call(Alert.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Alert] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Alert?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AlertTable>? where,
    int? offset,
    _is.OrderByBuilder<AlertTable>? orderBy,
    _is.OrderByListBuilder<AlertTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Alert>(
      where: where?.call(Alert.t),
      orderBy: orderBy?.call(Alert.t),
      orderByList: orderByList?.call(Alert.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Alert] by its [id] or null if no such row exists.
  Future<Alert?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Alert>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Alert]s in the list and returns the inserted rows.
  ///
  /// The returned [Alert]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Alert>> insert(
    _is.DatabaseSession session,
    List<Alert> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Alert>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Alert] and returns the inserted row.
  ///
  /// The returned [Alert] will have its `id` field set.
  Future<Alert> insertRow(
    _is.DatabaseSession session,
    Alert row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Alert>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Alert]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Alert]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Alert>> upsert(
    _is.DatabaseSession session,
    List<Alert> rows, {
    required _is.ColumnSelections<AlertTable> conflictColumns,
    _is.ColumnSelections<AlertTable>? updateColumns,
    _is.WhereExpressionBuilder<AlertTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Alert>(
      rows,
      conflictColumns: conflictColumns(Alert.t),
      updateColumns: updateColumns?.call(Alert.t),
      updateWhere: updateWhere?.call(Alert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Alert] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Alert] will have its `id` field set.
  Future<Alert?> upsertRow(
    _is.DatabaseSession session,
    Alert row, {
    required _is.ColumnSelections<AlertTable> conflictColumns,
    _is.ColumnSelections<AlertTable>? updateColumns,
    _is.WhereExpressionBuilder<AlertTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Alert>(
      row,
      conflictColumns: conflictColumns(Alert.t),
      updateColumns: updateColumns?.call(Alert.t),
      updateWhere: updateWhere?.call(Alert.t),
      transaction: transaction,
    );
  }

  /// Updates all [Alert]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Alert>> update(
    _is.DatabaseSession session,
    List<Alert> rows, {
    _is.ColumnSelections<AlertTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Alert>(
      rows,
      columns: columns?.call(Alert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Alert]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Alert> updateRow(
    _is.DatabaseSession session,
    Alert row, {
    _is.ColumnSelections<AlertTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Alert>(
      row,
      columns: columns?.call(Alert.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Alert] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Alert?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AlertUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Alert>(
      id,
      columnValues: columnValues(Alert.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Alert]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Alert>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AlertUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AlertTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AlertTable>? orderBy,
    _is.OrderByListBuilder<AlertTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Alert>(
      columnValues: columnValues(Alert.t.updateTable),
      where: where(Alert.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Alert.t),
      orderByList: orderByList?.call(Alert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Alert]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Alert>> delete(
    _is.DatabaseSession session,
    List<Alert> rows, {
    _is.OrderByBuilder<AlertTable>? orderBy,
    _is.OrderByListBuilder<AlertTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Alert>(
      rows,
      orderBy: orderBy?.call(Alert.t),
      orderByList: orderByList?.call(Alert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Alert].
  Future<Alert> deleteRow(
    _is.DatabaseSession session,
    Alert row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Alert>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Alert>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AlertTable> where,
    _is.OrderByBuilder<AlertTable>? orderBy,
    _is.OrderByListBuilder<AlertTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Alert>(
      where: where(Alert.t),
      orderBy: orderBy?.call(Alert.t),
      orderByList: orderByList?.call(Alert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AlertTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Alert>(
      where: where?.call(Alert.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Alert] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AlertTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Alert>(
      where: where(Alert.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
