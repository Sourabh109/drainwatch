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

/// A timestamped photograph and location record for a specific DrainPoint.
abstract class Observation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Observation._({
    this.id,
    required this.drainPointId,
    this.observerUserId,
    this.observerName,
    required this.photoStoragePath,
    this.photoContentType,
    this.photoBytesSize,
    required this.latitude,
    required this.longitude,
    this.userNotes,
    required this.capturedAt,
    required this.isSimulated,
    required this.createdAt,
  });

  factory Observation({
    int? id,
    required int drainPointId,
    String? observerUserId,
    String? observerName,
    required String photoStoragePath,
    String? photoContentType,
    int? photoBytesSize,
    required double latitude,
    required double longitude,
    String? userNotes,
    required DateTime capturedAt,
    required bool isSimulated,
    required DateTime createdAt,
  }) = _ObservationImpl;

  factory Observation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Observation(
      id: jsonSerialization['id'] as int?,
      drainPointId: jsonSerialization['drainPointId'] as int,
      observerUserId: jsonSerialization['observerUserId'] as String?,
      observerName: jsonSerialization['observerName'] as String?,
      photoStoragePath: jsonSerialization['photoStoragePath'] as String,
      photoContentType: jsonSerialization['photoContentType'] as String?,
      photoBytesSize: jsonSerialization['photoBytesSize'] as int?,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      userNotes: jsonSerialization['userNotes'] as String?,
      capturedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['capturedAt'],
      ),
      isSimulated: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulated'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ObservationTable();

  static const db = ObservationRepository._();

  @override
  int? id;

  int drainPointId;

  String? observerUserId;

  String? observerName;

  String photoStoragePath;

  String? photoContentType;

  int? photoBytesSize;

  double latitude;

  double longitude;

  String? userNotes;

  DateTime capturedAt;

  /// True only for clearly labelled simulated demonstration records.
  bool isSimulated;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Observation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Observation copyWith({
    int? id,
    int? drainPointId,
    String? observerUserId,
    String? observerName,
    String? photoStoragePath,
    String? photoContentType,
    int? photoBytesSize,
    double? latitude,
    double? longitude,
    String? userNotes,
    DateTime? capturedAt,
    bool? isSimulated,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Observation',
      if (id != null) 'id': id,
      'drainPointId': drainPointId,
      if (observerUserId != null) 'observerUserId': observerUserId,
      if (observerName != null) 'observerName': observerName,
      'photoStoragePath': photoStoragePath,
      if (photoContentType != null) 'photoContentType': photoContentType,
      if (photoBytesSize != null) 'photoBytesSize': photoBytesSize,
      'latitude': latitude,
      'longitude': longitude,
      if (userNotes != null) 'userNotes': userNotes,
      'capturedAt': capturedAt.toJson(),
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Observation',
      if (id != null) 'id': id,
      'drainPointId': drainPointId,
      if (observerUserId != null) 'observerUserId': observerUserId,
      if (observerName != null) 'observerName': observerName,
      'photoStoragePath': photoStoragePath,
      if (photoContentType != null) 'photoContentType': photoContentType,
      if (photoBytesSize != null) 'photoBytesSize': photoBytesSize,
      'latitude': latitude,
      'longitude': longitude,
      if (userNotes != null) 'userNotes': userNotes,
      'capturedAt': capturedAt.toJson(),
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
    };
  }

  static ObservationInclude include() {
    return ObservationInclude._();
  }

  static ObservationIncludeList includeList({
    _is.WhereExpressionBuilder<ObservationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ObservationTable>? orderBy,
    _is.OrderByListBuilder<ObservationTable>? orderByList,
    ObservationInclude? include,
  }) {
    return ObservationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Observation.t),
      orderByList: orderByList?.call(Observation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ObservationImpl extends Observation {
  _ObservationImpl({
    int? id,
    required int drainPointId,
    String? observerUserId,
    String? observerName,
    required String photoStoragePath,
    String? photoContentType,
    int? photoBytesSize,
    required double latitude,
    required double longitude,
    String? userNotes,
    required DateTime capturedAt,
    required bool isSimulated,
    required DateTime createdAt,
  }) : super._(
         id: id,
         drainPointId: drainPointId,
         observerUserId: observerUserId,
         observerName: observerName,
         photoStoragePath: photoStoragePath,
         photoContentType: photoContentType,
         photoBytesSize: photoBytesSize,
         latitude: latitude,
         longitude: longitude,
         userNotes: userNotes,
         capturedAt: capturedAt,
         isSimulated: isSimulated,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Observation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Observation copyWith({
    Object? id = _Undefined,
    int? drainPointId,
    Object? observerUserId = _Undefined,
    Object? observerName = _Undefined,
    String? photoStoragePath,
    Object? photoContentType = _Undefined,
    Object? photoBytesSize = _Undefined,
    double? latitude,
    double? longitude,
    Object? userNotes = _Undefined,
    DateTime? capturedAt,
    bool? isSimulated,
    DateTime? createdAt,
  }) {
    return Observation(
      id: id is int? ? id : this.id,
      drainPointId: drainPointId ?? this.drainPointId,
      observerUserId: observerUserId is String?
          ? observerUserId
          : this.observerUserId,
      observerName: observerName is String? ? observerName : this.observerName,
      photoStoragePath: photoStoragePath ?? this.photoStoragePath,
      photoContentType: photoContentType is String?
          ? photoContentType
          : this.photoContentType,
      photoBytesSize: photoBytesSize is int?
          ? photoBytesSize
          : this.photoBytesSize,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      userNotes: userNotes is String? ? userNotes : this.userNotes,
      capturedAt: capturedAt ?? this.capturedAt,
      isSimulated: isSimulated ?? this.isSimulated,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ObservationUpdateTable extends _is.UpdateTable<ObservationTable> {
  ObservationUpdateTable(super.table);

  _is.ColumnValue<int, int> drainPointId(int value) => _is.ColumnValue(
    table.drainPointId,
    value,
  );

  _is.ColumnValue<String, String> observerUserId(String? value) =>
      _is.ColumnValue(
        table.observerUserId,
        value,
      );

  _is.ColumnValue<String, String> observerName(String? value) =>
      _is.ColumnValue(
        table.observerName,
        value,
      );

  _is.ColumnValue<String, String> photoStoragePath(String value) =>
      _is.ColumnValue(
        table.photoStoragePath,
        value,
      );

  _is.ColumnValue<String, String> photoContentType(String? value) =>
      _is.ColumnValue(
        table.photoContentType,
        value,
      );

  _is.ColumnValue<int, int> photoBytesSize(int? value) => _is.ColumnValue(
    table.photoBytesSize,
    value,
  );

  _is.ColumnValue<double, double> latitude(double value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<String, String> userNotes(String? value) => _is.ColumnValue(
    table.userNotes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> capturedAt(DateTime value) =>
      _is.ColumnValue(
        table.capturedAt,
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
}

class ObservationTable extends _is.Table<int?> {
  ObservationTable({super.tableRelation}) : super(tableName: 'observation') {
    updateTable = ObservationUpdateTable(this);
    drainPointId = _is.ColumnInt(
      'drainPointId',
      this,
    );
    observerUserId = _is.ColumnString(
      'observerUserId',
      this,
    );
    observerName = _is.ColumnString(
      'observerName',
      this,
    );
    photoStoragePath = _is.ColumnString(
      'photoStoragePath',
      this,
    );
    photoContentType = _is.ColumnString(
      'photoContentType',
      this,
    );
    photoBytesSize = _is.ColumnInt(
      'photoBytesSize',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    userNotes = _is.ColumnString(
      'userNotes',
      this,
    );
    capturedAt = _is.ColumnDateTime(
      'capturedAt',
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
  }

  late final ObservationUpdateTable updateTable;

  late final _is.ColumnInt drainPointId;

  late final _is.ColumnString observerUserId;

  late final _is.ColumnString observerName;

  late final _is.ColumnString photoStoragePath;

  late final _is.ColumnString photoContentType;

  late final _is.ColumnInt photoBytesSize;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnString userNotes;

  late final _is.ColumnDateTime capturedAt;

  /// True only for clearly labelled simulated demonstration records.
  late final _is.ColumnBool isSimulated;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    drainPointId,
    observerUserId,
    observerName,
    photoStoragePath,
    photoContentType,
    photoBytesSize,
    latitude,
    longitude,
    userNotes,
    capturedAt,
    isSimulated,
    createdAt,
  ];
}

class ObservationInclude extends _is.IncludeObject {
  ObservationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Observation.t;
}

class ObservationIncludeList extends _is.IncludeList {
  ObservationIncludeList._({
    _is.WhereExpressionBuilder<ObservationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Observation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Observation.t;
}

class ObservationRepository {
  const ObservationRepository._();

  /// Returns a list of [Observation]s matching the given query parameters.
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
  Future<List<Observation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ObservationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ObservationTable>? orderBy,
    _is.OrderByListBuilder<ObservationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Observation>(
      where: where?.call(Observation.t),
      orderBy: orderBy?.call(Observation.t),
      orderByList: orderByList?.call(Observation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Observation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Observation.t`.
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
  _ida.Stream<List<Observation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ObservationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ObservationTable>? orderBy,
    _is.OrderByListBuilder<ObservationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Observation>(
      where: where?.call(Observation.t),
      orderBy: orderBy?.call(Observation.t),
      orderByList: orderByList?.call(Observation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Observation] matching the given query parameters.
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
  Future<Observation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ObservationTable>? where,
    int? offset,
    _is.OrderByBuilder<ObservationTable>? orderBy,
    _is.OrderByListBuilder<ObservationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Observation>(
      where: where?.call(Observation.t),
      orderBy: orderBy?.call(Observation.t),
      orderByList: orderByList?.call(Observation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Observation] by its [id] or null if no such row exists.
  Future<Observation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Observation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Observation]s in the list and returns the inserted rows.
  ///
  /// The returned [Observation]s will have their `id` fields set.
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
  Future<List<Observation>> insert(
    _is.DatabaseSession session,
    List<Observation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Observation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Observation] and returns the inserted row.
  ///
  /// The returned [Observation] will have its `id` field set.
  Future<Observation> insertRow(
    _is.DatabaseSession session,
    Observation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Observation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Observation]s in the list and returns the resulting rows.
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
  /// The returned [Observation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Observation>> upsert(
    _is.DatabaseSession session,
    List<Observation> rows, {
    required _is.ColumnSelections<ObservationTable> conflictColumns,
    _is.ColumnSelections<ObservationTable>? updateColumns,
    _is.WhereExpressionBuilder<ObservationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Observation>(
      rows,
      conflictColumns: conflictColumns(Observation.t),
      updateColumns: updateColumns?.call(Observation.t),
      updateWhere: updateWhere?.call(Observation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Observation] and returns the resulting row.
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
  /// The returned [Observation] will have its `id` field set.
  Future<Observation?> upsertRow(
    _is.DatabaseSession session,
    Observation row, {
    required _is.ColumnSelections<ObservationTable> conflictColumns,
    _is.ColumnSelections<ObservationTable>? updateColumns,
    _is.WhereExpressionBuilder<ObservationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Observation>(
      row,
      conflictColumns: conflictColumns(Observation.t),
      updateColumns: updateColumns?.call(Observation.t),
      updateWhere: updateWhere?.call(Observation.t),
      transaction: transaction,
    );
  }

  /// Updates all [Observation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Observation>> update(
    _is.DatabaseSession session,
    List<Observation> rows, {
    _is.ColumnSelections<ObservationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Observation>(
      rows,
      columns: columns?.call(Observation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Observation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Observation> updateRow(
    _is.DatabaseSession session,
    Observation row, {
    _is.ColumnSelections<ObservationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Observation>(
      row,
      columns: columns?.call(Observation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Observation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Observation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ObservationUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Observation>(
      id,
      columnValues: columnValues(Observation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Observation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Observation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ObservationUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ObservationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ObservationTable>? orderBy,
    _is.OrderByListBuilder<ObservationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Observation>(
      columnValues: columnValues(Observation.t.updateTable),
      where: where(Observation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Observation.t),
      orderByList: orderByList?.call(Observation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Observation]s in the list and returns the deleted rows.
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
  Future<List<Observation>> delete(
    _is.DatabaseSession session,
    List<Observation> rows, {
    _is.OrderByBuilder<ObservationTable>? orderBy,
    _is.OrderByListBuilder<ObservationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Observation>(
      rows,
      orderBy: orderBy?.call(Observation.t),
      orderByList: orderByList?.call(Observation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Observation].
  Future<Observation> deleteRow(
    _is.DatabaseSession session,
    Observation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Observation>(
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
  Future<List<Observation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ObservationTable> where,
    _is.OrderByBuilder<ObservationTable>? orderBy,
    _is.OrderByListBuilder<ObservationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Observation>(
      where: where(Observation.t),
      orderBy: orderBy?.call(Observation.t),
      orderByList: orderByList?.call(Observation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ObservationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Observation>(
      where: where?.call(Observation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Observation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ObservationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Observation>(
      where: where(Observation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
