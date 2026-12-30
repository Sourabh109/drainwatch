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
import 'package:drainwatch_client/src/protocol/protocol.dart' as _i6c7wo6q;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'condition_trend.dart' as _ikttqbgn;
import 'debris_level.dart' as _i7dq4sdt;
import 'image_quality.dart' as _i940s25m;
import 'visible_water_level.dart' as _ihgqnd7g;

/// Structured visual condition analysis and historical comparison for an Observation.
abstract class AIAnalysis
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      isSimulated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulated'],
      ),
      isFallbackAnalysis: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isFallbackAnalysis'],
      ),
      suitableForAnalysis: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['suitableForAnalysis'],
      ),
      debrisLevel: _i7dq4sdt.DebrisLevel.fromJson(
        (jsonSerialization['debrisLevel'] as String),
      ),
      visibleWater: _ihgqnd7g.VisibleWaterLevel.fromJson(
        (jsonSerialization['visibleWater'] as String),
      ),
      blockageIndicators: _i6c7wo6q.Protocol().deserialize<List<String>>(
        jsonSerialization['blockageIndicators'],
      ),
      imageQuality: _i940s25m.ImageQuality.fromJson(
        (jsonSerialization['imageQuality'] as String),
      ),
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      uncertaintyNotes: jsonSerialization['uncertaintyNotes'] as String?,
      observations: _i6c7wo6q.Protocol().deserialize<List<String>>(
        jsonSerialization['observations'],
      ),
      inspectionRecommended: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['inspectionRecommended'],
      ),
      conditionTrend: _ikttqbgn.ConditionTrend.fromJson(
        (jsonSerialization['conditionTrend'] as String),
      ),
      comparisonSummary: jsonSerialization['comparisonSummary'] as String?,
      severityScore: jsonSerialization['severityScore'] as int?,
      scoringBreakdown: jsonSerialization['scoringBreakdown'] as String?,
      rawResponseJson: jsonSerialization['rawResponseJson'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [AIAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
