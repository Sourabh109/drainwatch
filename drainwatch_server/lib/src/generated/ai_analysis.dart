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
import 'package:drainwatch_server/src/generated/protocol.dart' as _ib1n0egg;
import 'package:serverpod/serverpod.dart' as _is;
import 'condition_trend.dart' as _ikttqbgn;
import 'debris_level.dart' as _i7dq4sdt;
import 'image_quality.dart' as _i940s25m;
import 'visible_water_level.dart' as _ihgqnd7g;

/// Structured visual condition analysis and historical comparison for an Observation.
abstract class AIAnalysis
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AIAnalysis._({
    this.id,
    required this.observationId,
    required this.drainPointId,
    this.previousObservationId,
    required this.provider,
    required this.modelVersion,
    required this.isSimulated,
    required this.isFallbackAnalysis,
    required this.suitableForAnalysis,
    required this.debrisLevel,
    required this.visibleWater,
    required this.blockageIndicators,
    required this.imageQuality,
    required this.confidence,
    this.uncertaintyNotes,
    required this.observations,
    required this.inspectionRecommended,
    required this.conditionTrend,
    this.comparisonSummary,
    this.severityScore,
    this.scoringBreakdown,
    this.rawResponseJson,
    required this.createdAt,
  });

  factory AIAnalysis({
    int? id,
    required int observationId,
    required int drainPointId,
    int? previousObservationId,
    required String provider,
    required String modelVersion,
    required bool isSimulated,
    required bool isFallbackAnalysis,
    required bool suitableForAnalysis,
    required _i7dq4sdt.DebrisLevel debrisLevel,
    required _ihgqnd7g.VisibleWaterLevel visibleWater,
    required List<String> blockageIndicators,
    required _i940s25m.ImageQuality imageQuality,
    required double confidence,
    String? uncertaintyNotes,
    required List<String> observations,
    required bool inspectionRecommended,
    required _ikttqbgn.ConditionTrend conditionTrend,
    String? comparisonSummary,
    int? severityScore,
    String? scoringBreakdown,
    String? rawResponseJson,
    required DateTime createdAt,
  }) = _AIAnalysisImpl;

  factory AIAnalysis.fromJson(Map<String, dynamic> jsonSerialization) {
    return AIAnalysis(
      id: jsonSerialization['id'] as int?,
      observationId: jsonSerialization['observationId'] as int,
      drainPointId: jsonSerialization['drainPointId'] as int,
      previousObservationId: jsonSerialization['previousObservationId'] as int?,
      provider: jsonSerialization['provider'] as String,
      modelVersion: jsonSerialization['modelVersion'] as String,
      isSimulated: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulated'],
      ),
      isFallbackAnalysis: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isFallbackAnalysis'],
      ),
      suitableForAnalysis: _is.BoolJsonExtension.fromJson(
        jsonSerialization['suitableForAnalysis'],
      ),
      debrisLevel: _i7dq4sdt.DebrisLevel.fromJson(
        (jsonSerialization['debrisLevel'] as String),
      ),
      visibleWater: _ihgqnd7g.VisibleWaterLevel.fromJson(
        (jsonSerialization['visibleWater'] as String),
      ),
      blockageIndicators: _ib1n0egg.Protocol().deserialize<List<String>>(
        jsonSerialization['blockageIndicators'],
      ),
      imageQuality: _i940s25m.ImageQuality.fromJson(
        (jsonSerialization['imageQuality'] as String),
      ),
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      uncertaintyNotes: jsonSerialization['uncertaintyNotes'] as String?,
      observations: _ib1n0egg.Protocol().deserialize<List<String>>(
        jsonSerialization['observations'],
      ),
      inspectionRecommended: _is.BoolJsonExtension.fromJson(
        jsonSerialization['inspectionRecommended'],
      ),
      conditionTrend: _ikttqbgn.ConditionTrend.fromJson(
        (jsonSerialization['conditionTrend'] as String),
      ),
      comparisonSummary: jsonSerialization['comparisonSummary'] as String?,
      severityScore: jsonSerialization['severityScore'] as int?,
      scoringBreakdown: jsonSerialization['scoringBreakdown'] as String?,
      rawResponseJson: jsonSerialization['rawResponseJson'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = AIAnalysisTable();

  static const db = AIAnalysisRepository._();

  @override
  int? id;

  int observationId;

  int drainPointId;

  int? previousObservationId;

  /// e.g. "gemini-2.5-flash" or "dev-fallback" or "simulated-demo".
  String provider;

  String modelVersion;

  bool isSimulated;

  /// True when produced by the clearly labelled development fallback instead of live Gemini.
  bool isFallbackAnalysis;

  bool suitableForAnalysis;

  _i7dq4sdt.DebrisLevel debrisLevel;

  _ihgqnd7g.VisibleWaterLevel visibleWater;

  List<String> blockageIndicators;

  _i940s25m.ImageQuality imageQuality;

  double confidence;

  String? uncertaintyNotes;

  List<String> observations;

  bool inspectionRecommended;

  _ikttqbgn.ConditionTrend conditionTrend;

  String? comparisonSummary;

  /// Documented visible-signal heuristic (0-100); NOT a flood probability prediction.
  int? severityScore;

  String? scoringBreakdown;

  String? rawResponseJson;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AIAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AIAnalysis copyWith({
    int? id,
    int? observationId,
    int? drainPointId,
    int? previousObservationId,
    String? provider,
    String? modelVersion,
    bool? isSimulated,
    bool? isFallbackAnalysis,
    bool? suitableForAnalysis,
    _i7dq4sdt.DebrisLevel? debrisLevel,
    _ihgqnd7g.VisibleWaterLevel? visibleWater,
    List<String>? blockageIndicators,
    _i940s25m.ImageQuality? imageQuality,
    double? confidence,
    String? uncertaintyNotes,
    List<String>? observations,
    bool? inspectionRecommended,
    _ikttqbgn.ConditionTrend? conditionTrend,
    String? comparisonSummary,
    int? severityScore,
    String? scoringBreakdown,
    String? rawResponseJson,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AIAnalysis',
      if (id != null) 'id': id,
      'observationId': observationId,
      'drainPointId': drainPointId,
      if (previousObservationId != null)
        'previousObservationId': previousObservationId,
      'provider': provider,
      'modelVersion': modelVersion,
      'isSimulated': isSimulated,
      'isFallbackAnalysis': isFallbackAnalysis,
      'suitableForAnalysis': suitableForAnalysis,
      'debrisLevel': debrisLevel.toJson(),
      'visibleWater': visibleWater.toJson(),
      'blockageIndicators': blockageIndicators.toJson(),
      'imageQuality': imageQuality.toJson(),
      'confidence': confidence,
      if (uncertaintyNotes != null) 'uncertaintyNotes': uncertaintyNotes,
      'observations': observations.toJson(),
      'inspectionRecommended': inspectionRecommended,
      'conditionTrend': conditionTrend.toJson(),
      if (comparisonSummary != null) 'comparisonSummary': comparisonSummary,
      if (severityScore != null) 'severityScore': severityScore,
      if (scoringBreakdown != null) 'scoringBreakdown': scoringBreakdown,
      if (rawResponseJson != null) 'rawResponseJson': rawResponseJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AIAnalysis',
      if (id != null) 'id': id,
      'observationId': observationId,
      'drainPointId': drainPointId,
      if (previousObservationId != null)
        'previousObservationId': previousObservationId,
      'provider': provider,
      'modelVersion': modelVersion,
      'isSimulated': isSimulated,
      'isFallbackAnalysis': isFallbackAnalysis,
      'suitableForAnalysis': suitableForAnalysis,
      'debrisLevel': debrisLevel.toJson(),
      'visibleWater': visibleWater.toJson(),
      'blockageIndicators': blockageIndicators.toJson(),
      'imageQuality': imageQuality.toJson(),
      'confidence': confidence,
      if (uncertaintyNotes != null) 'uncertaintyNotes': uncertaintyNotes,
      'observations': observations.toJson(),
      'inspectionRecommended': inspectionRecommended,
      'conditionTrend': conditionTrend.toJson(),
      if (comparisonSummary != null) 'comparisonSummary': comparisonSummary,
      if (severityScore != null) 'severityScore': severityScore,
      if (scoringBreakdown != null) 'scoringBreakdown': scoringBreakdown,
      if (rawResponseJson != null) 'rawResponseJson': rawResponseJson,
      'createdAt': createdAt.toJson(),
    };
  }

  static AIAnalysisInclude include() {
    return AIAnalysisInclude._();
  }

  static AIAnalysisIncludeList includeList({
    _is.WhereExpressionBuilder<AIAnalysisTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AIAnalysisTable>? orderBy,
    _is.OrderByListBuilder<AIAnalysisTable>? orderByList,
    AIAnalysisInclude? include,
  }) {
    return AIAnalysisIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AIAnalysis.t),
      orderByList: orderByList?.call(AIAnalysis.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AIAnalysisImpl extends AIAnalysis {
  _AIAnalysisImpl({
    int? id,
    required int observationId,
    required int drainPointId,
    int? previousObservationId,
    required String provider,
    required String modelVersion,
    required bool isSimulated,
    required bool isFallbackAnalysis,
    required bool suitableForAnalysis,
    required _i7dq4sdt.DebrisLevel debrisLevel,
    required _ihgqnd7g.VisibleWaterLevel visibleWater,
    required List<String> blockageIndicators,
    required _i940s25m.ImageQuality imageQuality,
    required double confidence,
    String? uncertaintyNotes,
    required List<String> observations,
    required bool inspectionRecommended,
    required _ikttqbgn.ConditionTrend conditionTrend,
    String? comparisonSummary,
    int? severityScore,
    String? scoringBreakdown,
    String? rawResponseJson,
    required DateTime createdAt,
  }) : super._(
         id: id,
         observationId: observationId,
         drainPointId: drainPointId,
         previousObservationId: previousObservationId,
         provider: provider,
         modelVersion: modelVersion,
         isSimulated: isSimulated,
         isFallbackAnalysis: isFallbackAnalysis,
         suitableForAnalysis: suitableForAnalysis,
         debrisLevel: debrisLevel,
         visibleWater: visibleWater,
         blockageIndicators: blockageIndicators,
         imageQuality: imageQuality,
         confidence: confidence,
         uncertaintyNotes: uncertaintyNotes,
         observations: observations,
         inspectionRecommended: inspectionRecommended,
         conditionTrend: conditionTrend,
         comparisonSummary: comparisonSummary,
         severityScore: severityScore,
         scoringBreakdown: scoringBreakdown,
         rawResponseJson: rawResponseJson,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AIAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AIAnalysis copyWith({
    Object? id = _Undefined,
    int? observationId,
    int? drainPointId,
    Object? previousObservationId = _Undefined,
    String? provider,
    String? modelVersion,
    bool? isSimulated,
    bool? isFallbackAnalysis,
    bool? suitableForAnalysis,
    _i7dq4sdt.DebrisLevel? debrisLevel,
    _ihgqnd7g.VisibleWaterLevel? visibleWater,
    List<String>? blockageIndicators,
    _i940s25m.ImageQuality? imageQuality,
    double? confidence,
    Object? uncertaintyNotes = _Undefined,
    List<String>? observations,
    bool? inspectionRecommended,
    _ikttqbgn.ConditionTrend? conditionTrend,
    Object? comparisonSummary = _Undefined,
    Object? severityScore = _Undefined,
    Object? scoringBreakdown = _Undefined,
    Object? rawResponseJson = _Undefined,
    DateTime? createdAt,
  }) {
    return AIAnalysis(
      id: id is int? ? id : this.id,
      observationId: observationId ?? this.observationId,
      drainPointId: drainPointId ?? this.drainPointId,
      previousObservationId: previousObservationId is int?
          ? previousObservationId
          : this.previousObservationId,
      provider: provider ?? this.provider,
      modelVersion: modelVersion ?? this.modelVersion,
      isSimulated: isSimulated ?? this.isSimulated,
      isFallbackAnalysis: isFallbackAnalysis ?? this.isFallbackAnalysis,
      suitableForAnalysis: suitableForAnalysis ?? this.suitableForAnalysis,
      debrisLevel: debrisLevel ?? this.debrisLevel,
      visibleWater: visibleWater ?? this.visibleWater,
      blockageIndicators:
          blockageIndicators ??
          this.blockageIndicators.map((e0) => e0).toList(),
      imageQuality: imageQuality ?? this.imageQuality,
      confidence: confidence ?? this.confidence,
      uncertaintyNotes: uncertaintyNotes is String?
          ? uncertaintyNotes
          : this.uncertaintyNotes,
      observations: observations ?? this.observations.map((e0) => e0).toList(),
      inspectionRecommended:
          inspectionRecommended ?? this.inspectionRecommended,
      conditionTrend: conditionTrend ?? this.conditionTrend,
      comparisonSummary: comparisonSummary is String?
          ? comparisonSummary
          : this.comparisonSummary,
      severityScore: severityScore is int? ? severityScore : this.severityScore,
      scoringBreakdown: scoringBreakdown is String?
          ? scoringBreakdown
          : this.scoringBreakdown,
      rawResponseJson: rawResponseJson is String?
          ? rawResponseJson
          : this.rawResponseJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class AIAnalysisUpdateTable extends _is.UpdateTable<AIAnalysisTable> {
  AIAnalysisUpdateTable(super.table);

  _is.ColumnValue<int, int> observationId(int value) => _is.ColumnValue(
    table.observationId,
    value,
  );

  _is.ColumnValue<int, int> drainPointId(int value) => _is.ColumnValue(
    table.drainPointId,
    value,
  );

  _is.ColumnValue<int, int> previousObservationId(int? value) =>
      _is.ColumnValue(
        table.previousObservationId,
        value,
      );

  _is.ColumnValue<String, String> provider(String value) => _is.ColumnValue(
    table.provider,
    value,
  );

  _is.ColumnValue<String, String> modelVersion(String value) => _is.ColumnValue(
    table.modelVersion,
    value,
  );

  _is.ColumnValue<bool, bool> isSimulated(bool value) => _is.ColumnValue(
    table.isSimulated,
    value,
  );

  _is.ColumnValue<bool, bool> isFallbackAnalysis(bool value) => _is.ColumnValue(
    table.isFallbackAnalysis,
    value,
  );

  _is.ColumnValue<bool, bool> suitableForAnalysis(bool value) =>
      _is.ColumnValue(
        table.suitableForAnalysis,
        value,
      );

  _is.ColumnValue<_i7dq4sdt.DebrisLevel, _i7dq4sdt.DebrisLevel> debrisLevel(
    _i7dq4sdt.DebrisLevel value,
  ) => _is.ColumnValue(
    table.debrisLevel,
    value,
  );

  _is.ColumnValue<_ihgqnd7g.VisibleWaterLevel, _ihgqnd7g.VisibleWaterLevel>
  visibleWater(_ihgqnd7g.VisibleWaterLevel value) => _is.ColumnValue(
    table.visibleWater,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> blockageIndicators(
    List<String> value,
  ) => _is.ColumnValue(
    table.blockageIndicators,
    value,
  );

  _is.ColumnValue<_i940s25m.ImageQuality, _i940s25m.ImageQuality> imageQuality(
    _i940s25m.ImageQuality value,
  ) => _is.ColumnValue(
    table.imageQuality,
    value,
  );

  _is.ColumnValue<double, double> confidence(double value) => _is.ColumnValue(
    table.confidence,
    value,
  );

  _is.ColumnValue<String, String> uncertaintyNotes(String? value) =>
      _is.ColumnValue(
        table.uncertaintyNotes,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> observations(
    List<String> value,
  ) => _is.ColumnValue(
    table.observations,
    value,
  );

  _is.ColumnValue<bool, bool> inspectionRecommended(bool value) =>
      _is.ColumnValue(
        table.inspectionRecommended,
        value,
      );

  _is.ColumnValue<_ikttqbgn.ConditionTrend, _ikttqbgn.ConditionTrend>
  conditionTrend(_ikttqbgn.ConditionTrend value) => _is.ColumnValue(
    table.conditionTrend,
    value,
  );

  _is.ColumnValue<String, String> comparisonSummary(String? value) =>
      _is.ColumnValue(
        table.comparisonSummary,
        value,
      );

  _is.ColumnValue<int, int> severityScore(int? value) => _is.ColumnValue(
    table.severityScore,
    value,
  );

  _is.ColumnValue<String, String> scoringBreakdown(String? value) =>
      _is.ColumnValue(
        table.scoringBreakdown,
        value,
      );

  _is.ColumnValue<String, String> rawResponseJson(String? value) =>
      _is.ColumnValue(
        table.rawResponseJson,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class AIAnalysisTable extends _is.Table<int?> {
  AIAnalysisTable({super.tableRelation}) : super(tableName: 'ai_analysis') {
    updateTable = AIAnalysisUpdateTable(this);
    observationId = _is.ColumnInt(
      'observationId',
      this,
    );
    drainPointId = _is.ColumnInt(
      'drainPointId',
      this,
    );
    previousObservationId = _is.ColumnInt(
      'previousObservationId',
      this,
    );
    provider = _is.ColumnString(
      'provider',
      this,
    );
    modelVersion = _is.ColumnString(
      'modelVersion',
      this,
    );
    isSimulated = _is.ColumnBool(
      'isSimulated',
      this,
    );
    isFallbackAnalysis = _is.ColumnBool(
      'isFallbackAnalysis',
      this,
    );
    suitableForAnalysis = _is.ColumnBool(
      'suitableForAnalysis',
      this,
    );
    debrisLevel = _is.ColumnEnum(
      'debrisLevel',
      this,
      _is.EnumSerialization.byName,
    );
    visibleWater = _is.ColumnEnum(
      'visibleWater',
      this,
      _is.EnumSerialization.byName,
    );
    blockageIndicators = _is.ColumnSerializable<List<String>>(
      'blockageIndicators',
      this,
    );
    imageQuality = _is.ColumnEnum(
      'imageQuality',
      this,
      _is.EnumSerialization.byName,
    );
    confidence = _is.ColumnDouble(
      'confidence',
      this,
    );
    uncertaintyNotes = _is.ColumnString(
      'uncertaintyNotes',
      this,
    );
    observations = _is.ColumnSerializable<List<String>>(
      'observations',
      this,
    );
    inspectionRecommended = _is.ColumnBool(
      'inspectionRecommended',
      this,
    );
    conditionTrend = _is.ColumnEnum(
      'conditionTrend',
      this,
      _is.EnumSerialization.byName,
    );
    comparisonSummary = _is.ColumnString(
      'comparisonSummary',
      this,
    );
    severityScore = _is.ColumnInt(
      'severityScore',
      this,
    );
    scoringBreakdown = _is.ColumnString(
      'scoringBreakdown',
      this,
    );
    rawResponseJson = _is.ColumnString(
      'rawResponseJson',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final AIAnalysisUpdateTable updateTable;

  late final _is.ColumnInt observationId;

  late final _is.ColumnInt drainPointId;

  late final _is.ColumnInt previousObservationId;

  /// e.g. "gemini-2.5-flash" or "dev-fallback" or "simulated-demo".
  late final _is.ColumnString provider;

  late final _is.ColumnString modelVersion;

  late final _is.ColumnBool isSimulated;

  /// True when produced by the clearly labelled development fallback instead of live Gemini.
  late final _is.ColumnBool isFallbackAnalysis;

  late final _is.ColumnBool suitableForAnalysis;

  late final _is.ColumnEnum<_i7dq4sdt.DebrisLevel> debrisLevel;

  late final _is.ColumnEnum<_ihgqnd7g.VisibleWaterLevel> visibleWater;

  late final _is.ColumnSerializable<List<String>> blockageIndicators;

  late final _is.ColumnEnum<_i940s25m.ImageQuality> imageQuality;

  late final _is.ColumnDouble confidence;

  late final _is.ColumnString uncertaintyNotes;

  late final _is.ColumnSerializable<List<String>> observations;

  late final _is.ColumnBool inspectionRecommended;

  late final _is.ColumnEnum<_ikttqbgn.ConditionTrend> conditionTrend;

  late final _is.ColumnString comparisonSummary;

  /// Documented visible-signal heuristic (0-100); NOT a flood probability prediction.
  late final _is.ColumnInt severityScore;

  late final _is.ColumnString scoringBreakdown;

  late final _is.ColumnString rawResponseJson;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    observationId,
    drainPointId,
    previousObservationId,
    provider,
    modelVersion,
    isSimulated,
    isFallbackAnalysis,
    suitableForAnalysis,
    debrisLevel,
    visibleWater,
    blockageIndicators,
    imageQuality,
    confidence,
    uncertaintyNotes,
    observations,
    inspectionRecommended,
    conditionTrend,
    comparisonSummary,
    severityScore,
    scoringBreakdown,
    rawResponseJson,
    createdAt,
  ];
}

class AIAnalysisInclude extends _is.IncludeObject {
  AIAnalysisInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AIAnalysis.t;
}

class AIAnalysisIncludeList extends _is.IncludeList {
  AIAnalysisIncludeList._({
    _is.WhereExpressionBuilder<AIAnalysisTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AIAnalysis.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AIAnalysis.t;
}

class AIAnalysisRepository {
  const AIAnalysisRepository._();

  /// Returns a list of [AIAnalysis]s matching the given query parameters.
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
  Future<List<AIAnalysis>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AIAnalysisTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AIAnalysisTable>? orderBy,
    _is.OrderByListBuilder<AIAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AIAnalysis>(
      where: where?.call(AIAnalysis.t),
      orderBy: orderBy?.call(AIAnalysis.t),
      orderByList: orderByList?.call(AIAnalysis.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AIAnalysis]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AIAnalysis.t`.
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
  _ida.Stream<List<AIAnalysis>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AIAnalysisTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AIAnalysisTable>? orderBy,
    _is.OrderByListBuilder<AIAnalysisTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AIAnalysis>(
      where: where?.call(AIAnalysis.t),
      orderBy: orderBy?.call(AIAnalysis.t),
      orderByList: orderByList?.call(AIAnalysis.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AIAnalysis] matching the given query parameters.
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
  Future<AIAnalysis?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AIAnalysisTable>? where,
    int? offset,
    _is.OrderByBuilder<AIAnalysisTable>? orderBy,
    _is.OrderByListBuilder<AIAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AIAnalysis>(
      where: where?.call(AIAnalysis.t),
      orderBy: orderBy?.call(AIAnalysis.t),
      orderByList: orderByList?.call(AIAnalysis.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AIAnalysis] by its [id] or null if no such row exists.
  Future<AIAnalysis?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AIAnalysis>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AIAnalysis]s in the list and returns the inserted rows.
  ///
  /// The returned [AIAnalysis]s will have their `id` fields set.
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
  Future<List<AIAnalysis>> insert(
    _is.DatabaseSession session,
    List<AIAnalysis> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AIAnalysis>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AIAnalysis] and returns the inserted row.
  ///
  /// The returned [AIAnalysis] will have its `id` field set.
  Future<AIAnalysis> insertRow(
    _is.DatabaseSession session,
    AIAnalysis row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AIAnalysis>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AIAnalysis]s in the list and returns the resulting rows.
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
  /// The returned [AIAnalysis]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AIAnalysis>> upsert(
    _is.DatabaseSession session,
    List<AIAnalysis> rows, {
    required _is.ColumnSelections<AIAnalysisTable> conflictColumns,
    _is.ColumnSelections<AIAnalysisTable>? updateColumns,
    _is.WhereExpressionBuilder<AIAnalysisTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AIAnalysis>(
      rows,
      conflictColumns: conflictColumns(AIAnalysis.t),
      updateColumns: updateColumns?.call(AIAnalysis.t),
      updateWhere: updateWhere?.call(AIAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AIAnalysis] and returns the resulting row.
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
  /// The returned [AIAnalysis] will have its `id` field set.
  Future<AIAnalysis?> upsertRow(
    _is.DatabaseSession session,
    AIAnalysis row, {
    required _is.ColumnSelections<AIAnalysisTable> conflictColumns,
    _is.ColumnSelections<AIAnalysisTable>? updateColumns,
    _is.WhereExpressionBuilder<AIAnalysisTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AIAnalysis>(
      row,
      conflictColumns: conflictColumns(AIAnalysis.t),
      updateColumns: updateColumns?.call(AIAnalysis.t),
      updateWhere: updateWhere?.call(AIAnalysis.t),
      transaction: transaction,
    );
  }

  /// Updates all [AIAnalysis]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AIAnalysis>> update(
    _is.DatabaseSession session,
    List<AIAnalysis> rows, {
    _is.ColumnSelections<AIAnalysisTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AIAnalysis>(
      rows,
      columns: columns?.call(AIAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AIAnalysis]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AIAnalysis> updateRow(
    _is.DatabaseSession session,
    AIAnalysis row, {
    _is.ColumnSelections<AIAnalysisTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AIAnalysis>(
      row,
      columns: columns?.call(AIAnalysis.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AIAnalysis] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AIAnalysis?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AIAnalysisUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AIAnalysis>(
      id,
      columnValues: columnValues(AIAnalysis.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AIAnalysis]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AIAnalysis>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AIAnalysisUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AIAnalysisTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AIAnalysisTable>? orderBy,
    _is.OrderByListBuilder<AIAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AIAnalysis>(
      columnValues: columnValues(AIAnalysis.t.updateTable),
      where: where(AIAnalysis.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AIAnalysis.t),
      orderByList: orderByList?.call(AIAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AIAnalysis]s in the list and returns the deleted rows.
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
  Future<List<AIAnalysis>> delete(
    _is.DatabaseSession session,
    List<AIAnalysis> rows, {
    _is.OrderByBuilder<AIAnalysisTable>? orderBy,
    _is.OrderByListBuilder<AIAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AIAnalysis>(
      rows,
      orderBy: orderBy?.call(AIAnalysis.t),
      orderByList: orderByList?.call(AIAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AIAnalysis].
  Future<AIAnalysis> deleteRow(
    _is.DatabaseSession session,
    AIAnalysis row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AIAnalysis>(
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
  Future<List<AIAnalysis>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AIAnalysisTable> where,
    _is.OrderByBuilder<AIAnalysisTable>? orderBy,
    _is.OrderByListBuilder<AIAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AIAnalysis>(
      where: where(AIAnalysis.t),
      orderBy: orderBy?.call(AIAnalysis.t),
      orderByList: orderByList?.call(AIAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AIAnalysisTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AIAnalysis>(
      where: where?.call(AIAnalysis.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AIAnalysis] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AIAnalysisTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AIAnalysis>(
      where: where(AIAnalysis.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
