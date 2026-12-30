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
import 'observation.dart' as _iix7td33;

/// A paired Observation and its AIAnalysis for the Drain Memory timeline.
abstract class DrainTimelineEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DrainTimelineEntry._({
    required this.observation,
    this.analysis,
  });

  factory DrainTimelineEntry({
    required _iix7td33.Observation observation,
    _i2nim0aq.AIAnalysis? analysis,
  }) = _DrainTimelineEntryImpl;

  factory DrainTimelineEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return DrainTimelineEntry(
      observation: _i6c7wo6q.Protocol().deserialize<_iix7td33.Observation>(
        jsonSerialization['observation'],
      ),
      analysis: jsonSerialization['analysis'] == null
          ? null
          : _i6c7wo6q.Protocol().deserialize<_i2nim0aq.AIAnalysis>(
              jsonSerialization['analysis'],
            ),
    );
  }

  _iix7td33.Observation observation;

  _i2nim0aq.AIAnalysis? analysis;

  /// Returns a shallow copy of this [DrainTimelineEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DrainTimelineEntry copyWith({
    _iix7td33.Observation? observation,
    _i2nim0aq.AIAnalysis? analysis =
        const _UndefinedDrainTimelineEntry$analysis(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DrainTimelineEntry',
      'observation': observation.toJson(),
      if (analysis != null) 'analysis': analysis?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DrainTimelineEntry',
      'observation': observation.toJsonForProtocol(),
      if (analysis != null) 'analysis': analysis?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedDrainTimelineEntry$analysis extends _isc.UndefinedSentinel
    implements _i2nim0aq.AIAnalysis {
  const _UndefinedDrainTimelineEntry$analysis();
}

class _DrainTimelineEntryImpl extends DrainTimelineEntry {
  _DrainTimelineEntryImpl({
    required _iix7td33.Observation observation,
    _i2nim0aq.AIAnalysis? analysis,
  }) : super._(
         observation: observation,
         analysis: analysis,
       );

  /// Returns a shallow copy of this [DrainTimelineEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DrainTimelineEntry copyWith({
    _iix7td33.Observation? observation,
    _i2nim0aq.AIAnalysis? analysis =
        const _UndefinedDrainTimelineEntry$analysis(),
  }) {
    return DrainTimelineEntry(
      observation: observation ?? this.observation.copyWith(),
      analysis: analysis is _isc.UndefinedSentinel
          ? this.analysis?.copyWith()
          : analysis,
    );
  }
}
