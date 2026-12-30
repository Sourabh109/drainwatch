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
import 'verification_outcome.dart' as _izmxfswt;

/// Human verification record submitted against an inspection alert.
abstract class Verification
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Verification._({
    this.id,
    required this.alertId,
    required this.drainPointId,
    required this.verifierUserId,
    required this.verifierName,
    required this.outcome,
    this.notes,
    required this.verifiedAt,
    required this.isSimulated,
  });

  factory Verification({
    int? id,
    required int alertId,
    required int drainPointId,
    required String verifierUserId,
    required String verifierName,
    required _izmxfswt.VerificationOutcome outcome,
    String? notes,
    required DateTime verifiedAt,
    required bool isSimulated,
  }) = _VerificationImpl;

  factory Verification.fromJson(Map<String, dynamic> jsonSerialization) {
    return Verification(
      id: jsonSerialization['id'] as int?,
      alertId: jsonSerialization['alertId'] as int,
      drainPointId: jsonSerialization['drainPointId'] as int,
      verifierUserId: jsonSerialization['verifierUserId'] as String,
      verifierName: jsonSerialization['verifierName'] as String,
      outcome: _izmxfswt.VerificationOutcome.fromJson(
        (jsonSerialization['outcome'] as String),
      ),
      notes: jsonSerialization['notes'] as String?,
      verifiedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['verifiedAt'],
      ),
      isSimulated: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulated'],
      ),
    );
  }

  static final t = VerificationTable();

  static const db = VerificationRepository._();

  @override
  int? id;

  int alertId;

  int drainPointId;

  String verifierUserId;

  String verifierName;

  _izmxfswt.VerificationOutcome outcome;

  String? notes;

  DateTime verifiedAt;

  bool isSimulated;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Verification]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Verification copyWith({
    int? id,
    int? alertId,
    int? drainPointId,
    String? verifierUserId,
    String? verifierName,
    _izmxfswt.VerificationOutcome? outcome,
    String? notes,
    DateTime? verifiedAt,
    bool? isSimulated,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Verification',
      if (id != null) 'id': id,
      'alertId': alertId,
      'drainPointId': drainPointId,
      'verifierUserId': verifierUserId,
      'verifierName': verifierName,
      'outcome': outcome.toJson(),
      if (notes != null) 'notes': notes,
      'verifiedAt': verifiedAt.toJson(),
      'isSimulated': isSimulated,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Verification',
      if (id != null) 'id': id,
      'alertId': alertId,
      'drainPointId': drainPointId,
      'verifierUserId': verifierUserId,
      'verifierName': verifierName,
      'outcome': outcome.toJson(),
      if (notes != null) 'notes': notes,
      'verifiedAt': verifiedAt.toJson(),
      'isSimulated': isSimulated,
    };
  }

  static VerificationInclude include() {
    return VerificationInclude._();
  }

  static VerificationIncludeList includeList({
    _is.WhereExpressionBuilder<VerificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VerificationTable>? orderBy,
    _is.OrderByListBuilder<VerificationTable>? orderByList,
    VerificationInclude? include,
  }) {
    return VerificationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Verification.t),
      orderByList: orderByList?.call(Verification.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VerificationImpl extends Verification {
  _VerificationImpl({
    int? id,
    required int alertId,
    required int drainPointId,
    required String verifierUserId,
    required String verifierName,
    required _izmxfswt.VerificationOutcome outcome,
    String? notes,
    required DateTime verifiedAt,
    required bool isSimulated,
  }) : super._(
         id: id,
         alertId: alertId,
         drainPointId: drainPointId,
         verifierUserId: verifierUserId,
         verifierName: verifierName,
         outcome: outcome,
         notes: notes,
         verifiedAt: verifiedAt,
         isSimulated: isSimulated,
       );

  /// Returns a shallow copy of this [Verification]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Verification copyWith({
    Object? id = _Undefined,
    int? alertId,
    int? drainPointId,
    String? verifierUserId,
    String? verifierName,
    _izmxfswt.VerificationOutcome? outcome,
    Object? notes = _Undefined,
    DateTime? verifiedAt,
    bool? isSimulated,
  }) {
    return Verification(
      id: id is int? ? id : this.id,
      alertId: alertId ?? this.alertId,
      drainPointId: drainPointId ?? this.drainPointId,
      verifierUserId: verifierUserId ?? this.verifierUserId,
      verifierName: verifierName ?? this.verifierName,
      outcome: outcome ?? this.outcome,
      notes: notes is String? ? notes : this.notes,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      isSimulated: isSimulated ?? this.isSimulated,
    );
  }
}

class VerificationUpdateTable extends _is.UpdateTable<VerificationTable> {
  VerificationUpdateTable(super.table);

  _is.ColumnValue<int, int> alertId(int value) => _is.ColumnValue(
    table.alertId,
    value,
  );

  _is.ColumnValue<int, int> drainPointId(int value) => _is.ColumnValue(
    table.drainPointId,
    value,
  );

  _is.ColumnValue<String, String> verifierUserId(String value) =>
      _is.ColumnValue(
        table.verifierUserId,
        value,
      );

  _is.ColumnValue<String, String> verifierName(String value) => _is.ColumnValue(
    table.verifierName,
    value,
  );

  _is.ColumnValue<_izmxfswt.VerificationOutcome, _izmxfswt.VerificationOutcome>
  outcome(_izmxfswt.VerificationOutcome value) => _is.ColumnValue(
    table.outcome,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> verifiedAt(DateTime value) =>
      _is.ColumnValue(
        table.verifiedAt,
        value,
      );

  _is.ColumnValue<bool, bool> isSimulated(bool value) => _is.ColumnValue(
    table.isSimulated,
    value,
  );
}

class VerificationTable extends _is.Table<int?> {
  VerificationTable({super.tableRelation}) : super(tableName: 'verification') {
    updateTable = VerificationUpdateTable(this);
    alertId = _is.ColumnInt(
      'alertId',
      this,
    );
    drainPointId = _is.ColumnInt(
      'drainPointId',
      this,
    );
    verifierUserId = _is.ColumnString(
      'verifierUserId',
      this,
    );
    verifierName = _is.ColumnString(
      'verifierName',
      this,
    );
    outcome = _is.ColumnEnum(
      'outcome',
      this,
      _is.EnumSerialization.byName,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    verifiedAt = _is.ColumnDateTime(
      'verifiedAt',
      this,
    );
    isSimulated = _is.ColumnBool(
      'isSimulated',
      this,
    );
  }

  late final VerificationUpdateTable updateTable;

  late final _is.ColumnInt alertId;

  late final _is.ColumnInt drainPointId;

  late final _is.ColumnString verifierUserId;

  late final _is.ColumnString verifierName;

  late final _is.ColumnEnum<_izmxfswt.VerificationOutcome> outcome;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime verifiedAt;

  late final _is.ColumnBool isSimulated;

  @override
  List<_is.Column> get columns => [
    id,
    alertId,
    drainPointId,
    verifierUserId,
    verifierName,
    outcome,
    notes,
    verifiedAt,
    isSimulated,
  ];
}

class VerificationInclude extends _is.IncludeObject {
  VerificationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Verification.t;
}

class VerificationIncludeList extends _is.IncludeList {
  VerificationIncludeList._({
    _is.WhereExpressionBuilder<VerificationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Verification.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Verification.t;
}

class VerificationRepository {
  const VerificationRepository._();

  /// Returns a list of [Verification]s matching the given query parameters.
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
  Future<List<Verification>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VerificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VerificationTable>? orderBy,
    _is.OrderByListBuilder<VerificationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Verification>(
      where: where?.call(Verification.t),
      orderBy: orderBy?.call(Verification.t),
      orderByList: orderByList?.call(Verification.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Verification]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Verification.t`.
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
  _ida.Stream<List<Verification>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VerificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VerificationTable>? orderBy,
    _is.OrderByListBuilder<VerificationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Verification>(
      where: where?.call(Verification.t),
      orderBy: orderBy?.call(Verification.t),
      orderByList: orderByList?.call(Verification.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Verification] matching the given query parameters.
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
  Future<Verification?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VerificationTable>? where,
    int? offset,
    _is.OrderByBuilder<VerificationTable>? orderBy,
    _is.OrderByListBuilder<VerificationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Verification>(
      where: where?.call(Verification.t),
      orderBy: orderBy?.call(Verification.t),
      orderByList: orderByList?.call(Verification.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Verification] by its [id] or null if no such row exists.
  Future<Verification?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Verification>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Verification]s in the list and returns the inserted rows.
  ///
  /// The returned [Verification]s will have their `id` fields set.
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
  Future<List<Verification>> insert(
    _is.DatabaseSession session,
    List<Verification> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Verification>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Verification] and returns the inserted row.
  ///
  /// The returned [Verification] will have its `id` field set.
  Future<Verification> insertRow(
    _is.DatabaseSession session,
    Verification row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Verification>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Verification]s in the list and returns the resulting rows.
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
  /// The returned [Verification]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Verification>> upsert(
    _is.DatabaseSession session,
    List<Verification> rows, {
    required _is.ColumnSelections<VerificationTable> conflictColumns,
    _is.ColumnSelections<VerificationTable>? updateColumns,
    _is.WhereExpressionBuilder<VerificationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Verification>(
      rows,
      conflictColumns: conflictColumns(Verification.t),
      updateColumns: updateColumns?.call(Verification.t),
      updateWhere: updateWhere?.call(Verification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Verification] and returns the resulting row.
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
  /// The returned [Verification] will have its `id` field set.
  Future<Verification?> upsertRow(
    _is.DatabaseSession session,
    Verification row, {
    required _is.ColumnSelections<VerificationTable> conflictColumns,
    _is.ColumnSelections<VerificationTable>? updateColumns,
    _is.WhereExpressionBuilder<VerificationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Verification>(
      row,
      conflictColumns: conflictColumns(Verification.t),
      updateColumns: updateColumns?.call(Verification.t),
      updateWhere: updateWhere?.call(Verification.t),
      transaction: transaction,
    );
  }

  /// Updates all [Verification]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Verification>> update(
    _is.DatabaseSession session,
    List<Verification> rows, {
    _is.ColumnSelections<VerificationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Verification>(
      rows,
      columns: columns?.call(Verification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Verification]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Verification> updateRow(
    _is.DatabaseSession session,
    Verification row, {
    _is.ColumnSelections<VerificationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Verification>(
      row,
      columns: columns?.call(Verification.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Verification] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Verification?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VerificationUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Verification>(
      id,
      columnValues: columnValues(Verification.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Verification]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Verification>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VerificationUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<VerificationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VerificationTable>? orderBy,
    _is.OrderByListBuilder<VerificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Verification>(
      columnValues: columnValues(Verification.t.updateTable),
      where: where(Verification.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Verification.t),
      orderByList: orderByList?.call(Verification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Verification]s in the list and returns the deleted rows.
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
  Future<List<Verification>> delete(
    _is.DatabaseSession session,
    List<Verification> rows, {
    _is.OrderByBuilder<VerificationTable>? orderBy,
    _is.OrderByListBuilder<VerificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Verification>(
      rows,
      orderBy: orderBy?.call(Verification.t),
      orderByList: orderByList?.call(Verification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Verification].
  Future<Verification> deleteRow(
    _is.DatabaseSession session,
    Verification row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Verification>(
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
  Future<List<Verification>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VerificationTable> where,
    _is.OrderByBuilder<VerificationTable>? orderBy,
    _is.OrderByListBuilder<VerificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Verification>(
      where: where(Verification.t),
      orderBy: orderBy?.call(Verification.t),
      orderByList: orderByList?.call(Verification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VerificationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Verification>(
      where: where?.call(Verification.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Verification] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VerificationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Verification>(
      where: where(Verification.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
