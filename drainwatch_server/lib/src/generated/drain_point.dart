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
import 'condition_trend.dart' as _ikttqbgn;
import 'drain_status.dart' as _iojyvmnk;

/// A monitored public roadside drain with its persistent digital history.
abstract class DrainPoint
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DrainPoint._({
    this.id,
    required this.code,
    required this.name,
    this.description,
    this.roadName,
    this.locality,
    required this.latitude,
    required this.longitude,
    required this.currentStatus,
    required this.latestConditionTrend,
    required this.observationCount,
    this.lastObservedAt,
    required this.isSimulated,
    this.createdByUserId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DrainPoint({
    int? id,
    required String code,
    required String name,
    String? description,
    String? roadName,
    String? locality,
    required double latitude,
    required double longitude,
    required _iojyvmnk.DrainStatus currentStatus,
    required _ikttqbgn.ConditionTrend latestConditionTrend,
    required int observationCount,
    DateTime? lastObservedAt,
    required bool isSimulated,
    String? createdByUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DrainPointImpl;

  factory DrainPoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return DrainPoint(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      roadName: jsonSerialization['roadName'] as String?,
      locality: jsonSerialization['locality'] as String?,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      currentStatus: _iojyvmnk.DrainStatus.fromJson(
        (jsonSerialization['currentStatus'] as String),
      ),
      latestConditionTrend: _ikttqbgn.ConditionTrend.fromJson(
        (jsonSerialization['latestConditionTrend'] as String),
      ),
      observationCount: jsonSerialization['observationCount'] as int,
      lastObservedAt: jsonSerialization['lastObservedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastObservedAt'],
            ),
      isSimulated: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulated'],
      ),
      createdByUserId: jsonSerialization['createdByUserId'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = DrainPointTable();

  static const db = DrainPointRepository._();

  @override
  int? id;

  String code;

  String name;

  String? description;

  String? roadName;

  String? locality;

  double latitude;

  double longitude;

  _iojyvmnk.DrainStatus currentStatus;

  _ikttqbgn.ConditionTrend latestConditionTrend;

  int observationCount;

  DateTime? lastObservedAt;

  /// True only for clearly labelled simulated demonstration records.
  bool isSimulated;

  String? createdByUserId;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DrainPoint]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DrainPoint copyWith({
    int? id,
    String? code,
    String? name,
    String? description,
    String? roadName,
    String? locality,
    double? latitude,
    double? longitude,
    _iojyvmnk.DrainStatus? currentStatus,
    _ikttqbgn.ConditionTrend? latestConditionTrend,
    int? observationCount,
    DateTime? lastObservedAt = const _is.$UndefinedDateTime(),
    bool? isSimulated,
    String? createdByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DrainPoint',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      if (description != null) 'description': description,
      if (roadName != null) 'roadName': roadName,
      if (locality != null) 'locality': locality,
      'latitude': latitude,
      'longitude': longitude,
      'currentStatus': currentStatus.toJson(),
      'latestConditionTrend': latestConditionTrend.toJson(),
      'observationCount': observationCount,
      if (lastObservedAt != null) 'lastObservedAt': lastObservedAt?.toJson(),
      'isSimulated': isSimulated,
      if (createdByUserId != null) 'createdByUserId': createdByUserId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DrainPoint',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      if (description != null) 'description': description,
      if (roadName != null) 'roadName': roadName,
      if (locality != null) 'locality': locality,
      'latitude': latitude,
      'longitude': longitude,
      'currentStatus': currentStatus.toJson(),
      'latestConditionTrend': latestConditionTrend.toJson(),
      'observationCount': observationCount,
      if (lastObservedAt != null) 'lastObservedAt': lastObservedAt?.toJson(),
      'isSimulated': isSimulated,
      if (createdByUserId != null) 'createdByUserId': createdByUserId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static DrainPointInclude include() {
    return DrainPointInclude._();
  }

  static DrainPointIncludeList includeList({
    _is.WhereExpressionBuilder<DrainPointTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DrainPointTable>? orderBy,
    _is.OrderByListBuilder<DrainPointTable>? orderByList,
    DrainPointInclude? include,
  }) {
    return DrainPointIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DrainPoint.t),
      orderByList: orderByList?.call(DrainPoint.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DrainPointImpl extends DrainPoint {
  _DrainPointImpl({
    int? id,
    required String code,
    required String name,
    String? description,
    String? roadName,
    String? locality,
    required double latitude,
    required double longitude,
    required _iojyvmnk.DrainStatus currentStatus,
    required _ikttqbgn.ConditionTrend latestConditionTrend,
    required int observationCount,
    DateTime? lastObservedAt,
    required bool isSimulated,
    String? createdByUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         code: code,
         name: name,
         description: description,
         roadName: roadName,
         locality: locality,
         latitude: latitude,
         longitude: longitude,
         currentStatus: currentStatus,
         latestConditionTrend: latestConditionTrend,
         observationCount: observationCount,
         lastObservedAt: lastObservedAt,
         isSimulated: isSimulated,
         createdByUserId: createdByUserId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DrainPoint]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DrainPoint copyWith({
    Object? id = _Undefined,
    String? code,
    String? name,
    Object? description = _Undefined,
    Object? roadName = _Undefined,
    Object? locality = _Undefined,
    double? latitude,
    double? longitude,
    _iojyvmnk.DrainStatus? currentStatus,
    _ikttqbgn.ConditionTrend? latestConditionTrend,
    int? observationCount,
    DateTime? lastObservedAt = const _is.$UndefinedDateTime(),
    bool? isSimulated,
    Object? createdByUserId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DrainPoint(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      roadName: roadName is String? ? roadName : this.roadName,
      locality: locality is String? ? locality : this.locality,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      currentStatus: currentStatus ?? this.currentStatus,
      latestConditionTrend: latestConditionTrend ?? this.latestConditionTrend,
      observationCount: observationCount ?? this.observationCount,
      lastObservedAt: lastObservedAt is _is.UndefinedSentinel
          ? this.lastObservedAt
          : lastObservedAt,
      isSimulated: isSimulated ?? this.isSimulated,
      createdByUserId: createdByUserId is String?
          ? createdByUserId
          : this.createdByUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class DrainPointUpdateTable extends _is.UpdateTable<DrainPointTable> {
  DrainPointUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> roadName(String? value) => _is.ColumnValue(
    table.roadName,
    value,
  );

  _is.ColumnValue<String, String> locality(String? value) => _is.ColumnValue(
    table.locality,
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

  _is.ColumnValue<_iojyvmnk.DrainStatus, _iojyvmnk.DrainStatus> currentStatus(
    _iojyvmnk.DrainStatus value,
  ) => _is.ColumnValue(
    table.currentStatus,
    value,
  );

  _is.ColumnValue<_ikttqbgn.ConditionTrend, _ikttqbgn.ConditionTrend>
  latestConditionTrend(_ikttqbgn.ConditionTrend value) => _is.ColumnValue(
    table.latestConditionTrend,
    value,
  );

  _is.ColumnValue<int, int> observationCount(int value) => _is.ColumnValue(
    table.observationCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lastObservedAt(DateTime? value) =>
      _is.ColumnValue(
        table.lastObservedAt,
        value,
      );

  _is.ColumnValue<bool, bool> isSimulated(bool value) => _is.ColumnValue(
    table.isSimulated,
    value,
  );

  _is.ColumnValue<String, String> createdByUserId(String? value) =>
      _is.ColumnValue(
        table.createdByUserId,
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
}

class DrainPointTable extends _is.Table<int?> {
  DrainPointTable({super.tableRelation}) : super(tableName: 'drain_point') {
    updateTable = DrainPointUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    roadName = _is.ColumnString(
      'roadName',
      this,
    );
    locality = _is.ColumnString(
      'locality',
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
    currentStatus = _is.ColumnEnum(
      'currentStatus',
      this,
      _is.EnumSerialization.byName,
    );
    latestConditionTrend = _is.ColumnEnum(
      'latestConditionTrend',
      this,
      _is.EnumSerialization.byName,
    );
    observationCount = _is.ColumnInt(
      'observationCount',
      this,
    );
    lastObservedAt = _is.ColumnDateTime(
      'lastObservedAt',
      this,
    );
    isSimulated = _is.ColumnBool(
      'isSimulated',
      this,
    );
    createdByUserId = _is.ColumnString(
      'createdByUserId',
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
  }

  late final DrainPointUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString name;

  late final _is.ColumnString description;

  late final _is.ColumnString roadName;

  late final _is.ColumnString locality;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnEnum<_iojyvmnk.DrainStatus> currentStatus;

  late final _is.ColumnEnum<_ikttqbgn.ConditionTrend> latestConditionTrend;

  late final _is.ColumnInt observationCount;

  late final _is.ColumnDateTime lastObservedAt;

  /// True only for clearly labelled simulated demonstration records.
  late final _is.ColumnBool isSimulated;

  late final _is.ColumnString createdByUserId;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    name,
    description,
    roadName,
    locality,
    latitude,
    longitude,
    currentStatus,
    latestConditionTrend,
    observationCount,
    lastObservedAt,
    isSimulated,
    createdByUserId,
    createdAt,
    updatedAt,
  ];
}

class DrainPointInclude extends _is.IncludeObject {
  DrainPointInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DrainPoint.t;
}

class DrainPointIncludeList extends _is.IncludeList {
  DrainPointIncludeList._({
    _is.WhereExpressionBuilder<DrainPointTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DrainPoint.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DrainPoint.t;
}

class DrainPointRepository {
  const DrainPointRepository._();

  /// Returns a list of [DrainPoint]s matching the given query parameters.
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
  Future<List<DrainPoint>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DrainPointTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DrainPointTable>? orderBy,
    _is.OrderByListBuilder<DrainPointTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DrainPoint>(
      where: where?.call(DrainPoint.t),
      orderBy: orderBy?.call(DrainPoint.t),
      orderByList: orderByList?.call(DrainPoint.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DrainPoint]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DrainPoint.t`.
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
  _ida.Stream<List<DrainPoint>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DrainPointTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DrainPointTable>? orderBy,
    _is.OrderByListBuilder<DrainPointTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DrainPoint>(
      where: where?.call(DrainPoint.t),
      orderBy: orderBy?.call(DrainPoint.t),
      orderByList: orderByList?.call(DrainPoint.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DrainPoint] matching the given query parameters.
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
  Future<DrainPoint?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DrainPointTable>? where,
    int? offset,
    _is.OrderByBuilder<DrainPointTable>? orderBy,
    _is.OrderByListBuilder<DrainPointTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DrainPoint>(
      where: where?.call(DrainPoint.t),
      orderBy: orderBy?.call(DrainPoint.t),
      orderByList: orderByList?.call(DrainPoint.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DrainPoint] by its [id] or null if no such row exists.
  Future<DrainPoint?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DrainPoint>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DrainPoint]s in the list and returns the inserted rows.
  ///
  /// The returned [DrainPoint]s will have their `id` fields set.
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
  Future<List<DrainPoint>> insert(
    _is.DatabaseSession session,
    List<DrainPoint> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DrainPoint>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DrainPoint] and returns the inserted row.
  ///
  /// The returned [DrainPoint] will have its `id` field set.
  Future<DrainPoint> insertRow(
    _is.DatabaseSession session,
    DrainPoint row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DrainPoint>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DrainPoint]s in the list and returns the resulting rows.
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
  /// The returned [DrainPoint]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DrainPoint>> upsert(
    _is.DatabaseSession session,
    List<DrainPoint> rows, {
    required _is.ColumnSelections<DrainPointTable> conflictColumns,
    _is.ColumnSelections<DrainPointTable>? updateColumns,
    _is.WhereExpressionBuilder<DrainPointTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DrainPoint>(
      rows,
      conflictColumns: conflictColumns(DrainPoint.t),
      updateColumns: updateColumns?.call(DrainPoint.t),
      updateWhere: updateWhere?.call(DrainPoint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DrainPoint] and returns the resulting row.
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
  /// The returned [DrainPoint] will have its `id` field set.
  Future<DrainPoint?> upsertRow(
    _is.DatabaseSession session,
    DrainPoint row, {
    required _is.ColumnSelections<DrainPointTable> conflictColumns,
    _is.ColumnSelections<DrainPointTable>? updateColumns,
    _is.WhereExpressionBuilder<DrainPointTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DrainPoint>(
      row,
      conflictColumns: conflictColumns(DrainPoint.t),
      updateColumns: updateColumns?.call(DrainPoint.t),
      updateWhere: updateWhere?.call(DrainPoint.t),
      transaction: transaction,
    );
  }

  /// Updates all [DrainPoint]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DrainPoint>> update(
    _is.DatabaseSession session,
    List<DrainPoint> rows, {
    _is.ColumnSelections<DrainPointTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DrainPoint>(
      rows,
      columns: columns?.call(DrainPoint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DrainPoint]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DrainPoint> updateRow(
    _is.DatabaseSession session,
    DrainPoint row, {
    _is.ColumnSelections<DrainPointTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DrainPoint>(
      row,
      columns: columns?.call(DrainPoint.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DrainPoint] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DrainPoint?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DrainPointUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DrainPoint>(
      id,
      columnValues: columnValues(DrainPoint.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DrainPoint]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DrainPoint>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DrainPointUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DrainPointTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DrainPointTable>? orderBy,
    _is.OrderByListBuilder<DrainPointTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DrainPoint>(
      columnValues: columnValues(DrainPoint.t.updateTable),
      where: where(DrainPoint.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DrainPoint.t),
      orderByList: orderByList?.call(DrainPoint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DrainPoint]s in the list and returns the deleted rows.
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
  Future<List<DrainPoint>> delete(
    _is.DatabaseSession session,
    List<DrainPoint> rows, {
    _is.OrderByBuilder<DrainPointTable>? orderBy,
    _is.OrderByListBuilder<DrainPointTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DrainPoint>(
      rows,
      orderBy: orderBy?.call(DrainPoint.t),
      orderByList: orderByList?.call(DrainPoint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DrainPoint].
  Future<DrainPoint> deleteRow(
    _is.DatabaseSession session,
    DrainPoint row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DrainPoint>(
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
  Future<List<DrainPoint>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DrainPointTable> where,
    _is.OrderByBuilder<DrainPointTable>? orderBy,
    _is.OrderByListBuilder<DrainPointTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DrainPoint>(
      where: where(DrainPoint.t),
      orderBy: orderBy?.call(DrainPoint.t),
      orderByList: orderByList?.call(DrainPoint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DrainPointTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DrainPoint>(
      where: where?.call(DrainPoint.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DrainPoint] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DrainPointTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DrainPoint>(
      where: where(DrainPoint.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
