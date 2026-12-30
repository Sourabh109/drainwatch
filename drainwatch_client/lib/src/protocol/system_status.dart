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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Honest backend capability and configuration status exposed to the app.
abstract class SystemStatus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SystemStatus._({
    required this.geminiConfigured,
    required this.aiProviderLabel,
    required this.storageMode,
    required this.serverVersion,
    required this.totalSeededSimulatedDrains,
  });

  factory SystemStatus({
    required bool geminiConfigured,
    required String aiProviderLabel,
    required String storageMode,
    required String serverVersion,
    required int totalSeededSimulatedDrains,
  }) = _SystemStatusImpl;

  factory SystemStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return SystemStatus(
      geminiConfigured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['geminiConfigured'],
      ),
      aiProviderLabel: jsonSerialization['aiProviderLabel'] as String,
      storageMode: jsonSerialization['storageMode'] as String,
      serverVersion: jsonSerialization['serverVersion'] as String,
      totalSeededSimulatedDrains:
          jsonSerialization['totalSeededSimulatedDrains'] as int,
    );
  }

  bool geminiConfigured;

  String aiProviderLabel;

  String storageMode;

  String serverVersion;

  int totalSeededSimulatedDrains;

  /// Returns a shallow copy of this [SystemStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SystemStatus copyWith({
    bool? geminiConfigured,
    String? aiProviderLabel,
    String? storageMode,
    String? serverVersion,
    int? totalSeededSimulatedDrains,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SystemStatus',
      'geminiConfigured': geminiConfigured,
      'aiProviderLabel': aiProviderLabel,
      'storageMode': storageMode,
      'serverVersion': serverVersion,
      'totalSeededSimulatedDrains': totalSeededSimulatedDrains,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SystemStatus',
      'geminiConfigured': geminiConfigured,
      'aiProviderLabel': aiProviderLabel,
      'storageMode': storageMode,
      'serverVersion': serverVersion,
      'totalSeededSimulatedDrains': totalSeededSimulatedDrains,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SystemStatusImpl extends SystemStatus {
  _SystemStatusImpl({
    required bool geminiConfigured,
    required String aiProviderLabel,
    required String storageMode,
    required String serverVersion,
    required int totalSeededSimulatedDrains,
  }) : super._(
         geminiConfigured: geminiConfigured,
         aiProviderLabel: aiProviderLabel,
         storageMode: storageMode,
         serverVersion: serverVersion,
         totalSeededSimulatedDrains: totalSeededSimulatedDrains,
       );

  /// Returns a shallow copy of this [SystemStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SystemStatus copyWith({
    bool? geminiConfigured,
    String? aiProviderLabel,
    String? storageMode,
    String? serverVersion,
    int? totalSeededSimulatedDrains,
  }) {
    return SystemStatus(
      geminiConfigured: geminiConfigured ?? this.geminiConfigured,
      aiProviderLabel: aiProviderLabel ?? this.aiProviderLabel,
      storageMode: storageMode ?? this.storageMode,
      serverVersion: serverVersion ?? this.serverVersion,
      totalSeededSimulatedDrains:
          totalSeededSimulatedDrains ?? this.totalSeededSimulatedDrains,
    );
  }
}
