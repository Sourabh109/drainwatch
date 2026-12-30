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
import 'verification.dart' as _i9gujso6;

/// Enriched alert item with drain context, latest analysis, and verifications.
abstract class AlertDetailItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AlertDetailItem._({
    required this.alert,
    required this.drainPoint,
    this.latestAnalysis,
    required this.verifications,
  });

  factory AlertDetailItem({
    required _iqmz6gj4.Alert alert,
    required _il02myq7.DrainPoint drainPoint,
    _i2nim0aq.AIAnalysis? latestAnalysis,
    required List<_i9gujso6.Verification> verifications,
  }) = _AlertDetailItemImpl;

  factory AlertDetailItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return AlertDetailItem(
      alert: _i6c7wo6q.Protocol().deserialize<_iqmz6gj4.Alert>(
        jsonSerialization['alert'],
      ),
      drainPoint: _i6c7wo6q.Protocol().deserialize<_il02myq7.DrainPoint>(
        jsonSerialization['drainPoint'],
      ),
      latestAnalysis: jsonSerialization['latestAnalysis'] == null
          ? null
          : _i6c7wo6q.Protocol().deserialize<_i2nim0aq.AIAnalysis>(
              jsonSerialization['latestAnalysis'],
            ),
      verifications: _i6c7wo6q.Protocol()
          .deserialize<List<_i9gujso6.Verification>>(
            jsonSerialization['verifications'],
          ),
    );
  }

  _iqmz6gj4.Alert alert;

  _il02myq7.DrainPoint drainPoint;

  _i2nim0aq.AIAnalysis? latestAnalysis;

  List<_i9gujso6.Verification> verifications;

  /// Returns a shallow copy of this [AlertDetailItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AlertDetailItem copyWith({
    _iqmz6gj4.Alert? alert,
    _il02myq7.DrainPoint? drainPoint,
    _i2nim0aq.AIAnalysis? latestAnalysis =
        const _UndefinedAlertDetailItem$latestAnalysis(),
    List<_i9gujso6.Verification>? verifications,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AlertDetailItem',
      'alert': alert.toJson(),
      'drainPoint': drainPoint.toJson(),
      if (latestAnalysis != null) 'latestAnalysis': latestAnalysis?.toJson(),
      'verifications': verifications.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AlertDetailItem',
      'alert': alert.toJsonForProtocol(),
      'drainPoint': drainPoint.toJsonForProtocol(),
      if (latestAnalysis != null)
        'latestAnalysis': latestAnalysis?.toJsonForProtocol(),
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

class _UndefinedAlertDetailItem$latestAnalysis extends _isc.UndefinedSentinel
    implements _i2nim0aq.AIAnalysis {
  const _UndefinedAlertDetailItem$latestAnalysis();
}

class _AlertDetailItemImpl extends AlertDetailItem {
  _AlertDetailItemImpl({
    required _iqmz6gj4.Alert alert,
    required _il02myq7.DrainPoint drainPoint,
    _i2nim0aq.AIAnalysis? latestAnalysis,
    required List<_i9gujso6.Verification> verifications,
  }) : super._(
         alert: alert,
         drainPoint: drainPoint,
         latestAnalysis: latestAnalysis,
         verifications: verifications,
       );

  /// Returns a shallow copy of this [AlertDetailItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AlertDetailItem copyWith({
    _iqmz6gj4.Alert? alert,
    _il02myq7.DrainPoint? drainPoint,
    _i2nim0aq.AIAnalysis? latestAnalysis =
        const _UndefinedAlertDetailItem$latestAnalysis(),
    List<_i9gujso6.Verification>? verifications,
  }) {
    return AlertDetailItem(
      alert: alert ?? this.alert.copyWith(),
      drainPoint: drainPoint ?? this.drainPoint.copyWith(),
      latestAnalysis: latestAnalysis is _isc.UndefinedSentinel
          ? this.latestAnalysis?.copyWith()
          : latestAnalysis,
      verifications:
          verifications ??
          this.verifications.map((e0) => e0.copyWith()).toList(),
    );
  }
}
