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
import 'user_profile.dart' as _ir2mn8w1;

/// Authenticated user profile and contribution counts.
abstract class UserStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserStats._({
    required this.profile,
    required this.observationCount,
    required this.verificationCount,
    required this.drainsCreatedCount,
  });

  factory UserStats({
    required _ir2mn8w1.UserProfile profile,
    required int observationCount,
    required int verificationCount,
    required int drainsCreatedCount,
  }) = _UserStatsImpl;

  factory UserStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserStats(
      profile: _i6c7wo6q.Protocol().deserialize<_ir2mn8w1.UserProfile>(
        jsonSerialization['profile'],
      ),
      observationCount: jsonSerialization['observationCount'] as int,
      verificationCount: jsonSerialization['verificationCount'] as int,
      drainsCreatedCount: jsonSerialization['drainsCreatedCount'] as int,
    );
  }

  _ir2mn8w1.UserProfile profile;

  int observationCount;

  int verificationCount;

  int drainsCreatedCount;

  /// Returns a shallow copy of this [UserStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserStats copyWith({
    _ir2mn8w1.UserProfile? profile,
    int? observationCount,
    int? verificationCount,
    int? drainsCreatedCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserStats',
      'profile': profile.toJson(),
      'observationCount': observationCount,
      'verificationCount': verificationCount,
      'drainsCreatedCount': drainsCreatedCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserStats',
      'profile': profile.toJsonForProtocol(),
      'observationCount': observationCount,
      'verificationCount': verificationCount,
      'drainsCreatedCount': drainsCreatedCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UserStatsImpl extends UserStats {
  _UserStatsImpl({
    required _ir2mn8w1.UserProfile profile,
    required int observationCount,
    required int verificationCount,
    required int drainsCreatedCount,
  }) : super._(
         profile: profile,
         observationCount: observationCount,
         verificationCount: verificationCount,
         drainsCreatedCount: drainsCreatedCount,
       );

  /// Returns a shallow copy of this [UserStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserStats copyWith({
    _ir2mn8w1.UserProfile? profile,
    int? observationCount,
    int? verificationCount,
    int? drainsCreatedCount,
  }) {
    return UserStats(
      profile: profile ?? this.profile.copyWith(),
      observationCount: observationCount ?? this.observationCount,
      verificationCount: verificationCount ?? this.verificationCount,
      drainsCreatedCount: drainsCreatedCount ?? this.drainsCreatedCount,
    );
  }
}
