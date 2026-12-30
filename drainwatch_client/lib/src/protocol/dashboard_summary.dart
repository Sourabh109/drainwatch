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
import 'drain_point.dart' as _il02myq7;
import 'drain_timeline_entry.dart' as _inecl8jy;

/// Aggregated metrics and recent items for the Home Dashboard.
abstract class DashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummary._({
    required this.totalDrains,
    required this.drainsNeedingInspection,
    required this.openAlerts,
    required this.totalObservations,
    required this.simulatedDrainCount,
    required this.recentDrains,
    required this.recentChanges,
    required this.nearbyDrains,
  });

  factory DashboardSummary({
    required int totalDrains,
    required int drainsNeedingInspection,
    required int openAlerts,
    required int totalObservations,
    required int simulatedDrainCount,
    required List<_il02myq7.DrainPoint> recentDrains,
    required List<_inecl8jy.DrainTimelineEntry> recentChanges,
    required List<_il02myq7.DrainPoint> nearbyDrains,
  }) = _DashboardSummaryImpl;

  factory DashboardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummary(
      totalDrains: jsonSerialization['totalDrains'] as int,
      drainsNeedingInspection:
          jsonSerialization['drainsNeedingInspection'] as int,
      openAlerts: jsonSerialization['openAlerts'] as int,
      totalObservations: jsonSerialization['totalObservations'] as int,
      simulatedDrainCount: jsonSerialization['simulatedDrainCount'] as int,
      recentDrains: _i6c7wo6q.Protocol()
          .deserialize<List<_il02myq7.DrainPoint>>(
            jsonSerialization['recentDrains'],
          ),
      recentChanges: _i6c7wo6q.Protocol()
          .deserialize<List<_inecl8jy.DrainTimelineEntry>>(
            jsonSerialization['recentChanges'],
          ),
      nearbyDrains: _i6c7wo6q.Protocol()
          .deserialize<List<_il02myq7.DrainPoint>>(
            jsonSerialization['nearbyDrains'],
          ),
    );
  }

  int totalDrains;

  int drainsNeedingInspection;

  int openAlerts;

  int totalObservations;

  int simulatedDrainCount;

  List<_il02myq7.DrainPoint> recentDrains;

  List<_inecl8jy.DrainTimelineEntry> recentChanges;

  List<_il02myq7.DrainPoint> nearbyDrains;

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummary copyWith({
    int? totalDrains,
    int? drainsNeedingInspection,
    int? openAlerts,
    int? totalObservations,
    int? simulatedDrainCount,
    List<_il02myq7.DrainPoint>? recentDrains,
    List<_inecl8jy.DrainTimelineEntry>? recentChanges,
    List<_il02myq7.DrainPoint>? nearbyDrains,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummary',
      'totalDrains': totalDrains,
      'drainsNeedingInspection': drainsNeedingInspection,
      'openAlerts': openAlerts,
      'totalObservations': totalObservations,
      'simulatedDrainCount': simulatedDrainCount,
      'recentDrains': recentDrains.toJson(valueToJson: (v) => v.toJson()),
      'recentChanges': recentChanges.toJson(valueToJson: (v) => v.toJson()),
      'nearbyDrains': nearbyDrains.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummary',
      'totalDrains': totalDrains,
      'drainsNeedingInspection': drainsNeedingInspection,
      'openAlerts': openAlerts,
      'totalObservations': totalObservations,
      'simulatedDrainCount': simulatedDrainCount,
      'recentDrains': recentDrains.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentChanges': recentChanges.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'nearbyDrains': nearbyDrains.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DashboardSummaryImpl extends DashboardSummary {
  _DashboardSummaryImpl({
    required int totalDrains,
    required int drainsNeedingInspection,
    required int openAlerts,
    required int totalObservations,
    required int simulatedDrainCount,
    required List<_il02myq7.DrainPoint> recentDrains,
    required List<_inecl8jy.DrainTimelineEntry> recentChanges,
    required List<_il02myq7.DrainPoint> nearbyDrains,
  }) : super._(
         totalDrains: totalDrains,
         drainsNeedingInspection: drainsNeedingInspection,
         openAlerts: openAlerts,
         totalObservations: totalObservations,
         simulatedDrainCount: simulatedDrainCount,
         recentDrains: recentDrains,
         recentChanges: recentChanges,
         nearbyDrains: nearbyDrains,
       );

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummary copyWith({
    int? totalDrains,
    int? drainsNeedingInspection,
    int? openAlerts,
    int? totalObservations,
    int? simulatedDrainCount,
    List<_il02myq7.DrainPoint>? recentDrains,
    List<_inecl8jy.DrainTimelineEntry>? recentChanges,
    List<_il02myq7.DrainPoint>? nearbyDrains,
  }) {
    return DashboardSummary(
      totalDrains: totalDrains ?? this.totalDrains,
      drainsNeedingInspection:
          drainsNeedingInspection ?? this.drainsNeedingInspection,
      openAlerts: openAlerts ?? this.openAlerts,
      totalObservations: totalObservations ?? this.totalObservations,
      simulatedDrainCount: simulatedDrainCount ?? this.simulatedDrainCount,
      recentDrains:
          recentDrains ?? this.recentDrains.map((e0) => e0.copyWith()).toList(),
      recentChanges:
          recentChanges ??
          this.recentChanges.map((e0) => e0.copyWith()).toList(),
      nearbyDrains:
          nearbyDrains ?? this.nearbyDrains.map((e0) => e0.copyWith()).toList(),
    );
  }
}
