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
import 'ai_analysis.dart' as _i2nim0aq;
import 'alert.dart' as _iqmz6gj4;
import 'drain_point.dart' as _il02myq7;
import 'observation.dart' as _iix7td33;

/// Result returned immediately after submitting a drain observation photograph.
abstract class ObservationSubmissionResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ObservationSubmissionResult._({
    required this.observation,
    required this.analysis,
    this.previousAnalysis,
    this.generatedAlert,
    required this.updatedDrainPoint,
  });

  factory ObservationSubmissionResult({
    required _iix7td33.Observation observation,
    required _i2nim0aq.AIAnalysis analysis,
    _i2nim0aq.AIAnalysis? previousAnalysis,
    _iqmz6gj4.Alert? generatedAlert,
    required _il02myq7.DrainPoint updatedDrainPoint,
  }) = _ObservationSubmissionResultImpl;

  factory ObservationSubmissionResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ObservationSubmissionResult(
      observation: _i6c7wo6q.Protocol().deserialize<_iix7td33.Observation>(
        jsonSerialization['observation'],
      ),
      analysis: _i6c7wo6q.Protocol().deserialize<_i2nim0aq.AIAnalysis>(
        jsonSerialization['analysis'],
      ),
      previousAnalysis: jsonSerialization['previousAnalysis'] == null
          ? null
          : _i6c7wo6q.Protocol().deserialize<_i2nim0aq.AIAnalysis>(
              jsonSerialization['previousAnalysis'],
            ),
      generatedAlert: jsonSerialization['generatedAlert'] == null
          ? null
          : _i6c7wo6q.Protocol().deserialize<_iqmz6gj4.Alert>(
              jsonSerialization['generatedAlert'],
            ),
      updatedDrainPoint: _i6c7wo6q.Protocol().deserialize<_il02myq7.DrainPoint>(
        jsonSerialization['updatedDrainPoint'],
      ),
    );
  }

  _iix7td33.Observation observation;

  _i2nim0aq.AIAnalysis analysis;

  _i2nim0aq.AIAnalysis? previousAnalysis;

  _iqmz6gj4.Alert? generatedAlert;

  _il02myq7.DrainPoint updatedDrainPoint;

  /// Returns a shallow copy of this [ObservationSubmissionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ObservationSubmissionResult copyWith({
    _iix7td33.Observation? observation,
    _i2nim0aq.AIAnalysis? analysis,
    _i2nim0aq.AIAnalysis? previousAnalysis =
        const _UndefinedObservationSubmissionResult$previousAnalysis(),
    _iqmz6gj4.Alert? generatedAlert =
        const _UndefinedObservationSubmissionResult$generatedAlert(),
    _il02myq7.DrainPoint? updatedDrainPoint,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ObservationSubmissionResult',
      'observation': observation.toJson(),
      'analysis': analysis.toJson(),
      if (previousAnalysis != null)
        'previousAnalysis': previousAnalysis?.toJson(),
      if (generatedAlert != null) 'generatedAlert': generatedAlert?.toJson(),
      'updatedDrainPoint': updatedDrainPoint.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ObservationSubmissionResult',
      'observation': observation.toJsonForProtocol(),
      'analysis': analysis.toJsonForProtocol(),
      if (previousAnalysis != null)
        'previousAnalysis': previousAnalysis?.toJsonForProtocol(),
      if (generatedAlert != null)
        'generatedAlert': generatedAlert?.toJsonForProtocol(),
      'updatedDrainPoint': updatedDrainPoint.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedObservationSubmissionResult$previousAnalysis
    extends _isc.UndefinedSentinel
    implements _i2nim0aq.AIAnalysis {
  const _UndefinedObservationSubmissionResult$previousAnalysis();
}

class _UndefinedObservationSubmissionResult$generatedAlert
    extends _isc.UndefinedSentinel
    implements _iqmz6gj4.Alert {
  const _UndefinedObservationSubmissionResult$generatedAlert();
}

class _ObservationSubmissionResultImpl extends ObservationSubmissionResult {
  _ObservationSubmissionResultImpl({
    required _iix7td33.Observation observation,
    required _i2nim0aq.AIAnalysis analysis,
    _i2nim0aq.AIAnalysis? previousAnalysis,
    _iqmz6gj4.Alert? generatedAlert,
    required _il02myq7.DrainPoint updatedDrainPoint,
  }) : super._(
         observation: observation,
         analysis: analysis,
         previousAnalysis: previousAnalysis,
         generatedAlert: generatedAlert,
         updatedDrainPoint: updatedDrainPoint,
       );

  /// Returns a shallow copy of this [ObservationSubmissionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ObservationSubmissionResult copyWith({
    _iix7td33.Observation? observation,
    _i2nim0aq.AIAnalysis? analysis,
    _i2nim0aq.AIAnalysis? previousAnalysis =
        const _UndefinedObservationSubmissionResult$previousAnalysis(),
    _iqmz6gj4.Alert? generatedAlert =
        const _UndefinedObservationSubmissionResult$generatedAlert(),
    _il02myq7.DrainPoint? updatedDrainPoint,
  }) {
    return ObservationSubmissionResult(
      observation: observation ?? this.observation.copyWith(),
      analysis: analysis ?? this.analysis.copyWith(),
      previousAnalysis: previousAnalysis is _isc.UndefinedSentinel
          ? this.previousAnalysis?.copyWith()
          : previousAnalysis,
      generatedAlert: generatedAlert is _isc.UndefinedSentinel
          ? this.generatedAlert?.copyWith()
          : generatedAlert,
      updatedDrainPoint: updatedDrainPoint ?? this.updatedDrainPoint.copyWith(),
    );
  }
}
