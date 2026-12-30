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
import 'alert.dart' as _iqmz6gj4;
import 'drain_point.dart' as _il02myq7;
import 'drain_timeline_entry.dart' as _inecl8jy;
import 'verification.dart' as _i9gujso6;

/// Complete detail bundle for a DrainPoint screen and timeline.
abstract class DrainDetailBundle
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DrainDetailBundle._({
    required this.drainPoint,
    required this.timeline,
    required this.alerts,
    required this.verifications,
  });

  factory DrainDetailBundle({
    required _il02myq7.DrainPoint drainPoint,
    required List<_inecl8jy.DrainTimelineEntry> timeline,
    required List<_iqmz6gj4.Alert> alerts,
    required List<_i9gujso6.Verification> verifications,
  }) = _DrainDetailBundleImpl;

  factory DrainDetailBundle.fromJson(Map<String, dynamic> jsonSerialization) {
    return DrainDetailBundle(
      drainPoint: _i6c7wo6q.Protocol().deserialize<_il02myq7.DrainPoint>(
        jsonSerialization['drainPoint'],
      ),
      timeline: _i6c7wo6q.Protocol()
          .deserialize<List<_inecl8jy.DrainTimelineEntry>>(
            jsonSerialization['timeline'],
          ),
      alerts: _i6c7wo6q.Protocol().deserialize<List<_iqmz6gj4.Alert>>(
        jsonSerialization['alerts'],
      ),
      verifications: _i6c7wo6q.Protocol()
          .deserialize<List<_i9gujso6.Verification>>(
            jsonSerialization['verifications'],
          ),
    );
  }

  _il02myq7.DrainPoint drainPoint;

  List<_inecl8jy.DrainTimelineEntry> timeline;

  List<_iqmz6gj4.Alert> alerts;

  List<_i9gujso6.Verification> verifications;

  /// Returns a shallow copy of this [DrainDetailBundle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DrainDetailBundle copyWith({
    _il02myq7.DrainPoint? drainPoint,
    List<_inecl8jy.DrainTimelineEntry>? timeline,
    List<_iqmz6gj4.Alert>? alerts,
    List<_i9gujso6.Verification>? verifications,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DrainDetailBundle',
      'drainPoint': drainPoint.toJson(),
      'timeline': timeline.toJson(valueToJson: (v) => v.toJson()),
      'alerts': alerts.toJson(valueToJson: (v) => v.toJson()),
      'verifications': verifications.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DrainDetailBundle',
      'drainPoint': drainPoint.toJsonForProtocol(),
      'timeline': timeline.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'alerts': alerts.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'verifications': verifications.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DrainDetailBundleImpl extends DrainDetailBundle {
  _DrainDetailBundleImpl({
    required _il02myq7.DrainPoint drainPoint,
    required List<_inecl8jy.DrainTimelineEntry> timeline,
    required List<_iqmz6gj4.Alert> alerts,
    required List<_i9gujso6.Verification> verifications,
  }) : super._(
         drainPoint: drainPoint,
         timeline: timeline,
         alerts: alerts,
         verifications: verifications,
       );

  /// Returns a shallow copy of this [DrainDetailBundle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DrainDetailBundle copyWith({
    _il02myq7.DrainPoint? drainPoint,
    List<_inecl8jy.DrainTimelineEntry>? timeline,
    List<_iqmz6gj4.Alert>? alerts,
    List<_i9gujso6.Verification>? verifications,
  }) {
    return DrainDetailBundle(
      drainPoint: drainPoint ?? this.drainPoint.copyWith(),
      timeline: timeline ?? this.timeline.map((e0) => e0.copyWith()).toList(),
      alerts: alerts ?? this.alerts.map((e0) => e0.copyWith()).toList(),
      verifications:
          verifications ??
          this.verifications.map((e0) => e0.copyWith()).toList(),
    );
  }
}
