import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Manages authenticated user profiles, roles, and contribution statistics.
class UserProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns the signed-in user's profile, creating one on first access.
  Future<UserProfile> getOrCreateMyProfile(
    Session session, {
    String? displayName,
    String? neighborhood,
    String? email,
  }) async {
    final auth = session.authenticated!;
    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(auth.userIdentifier),
    );
    if (existing != null) {
      return existing;
    }

    final now = DateTime.now().toUtc();
    final safeName = (displayName?.trim().isNotEmpty == true)
        ? displayName!.trim()
        : 'DrainWatch Contributor';

    return UserProfile.db.insertRow(
      session,
      UserProfile(
        authUserId: auth.userIdentifier,
        displayName: safeName,
        email: _trimOrNull(email),
        role: UserRole.citizen,
        neighborhood: _trimOrNull(neighborhood),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Updates mutable profile fields (never allows self-elevation of role).
  Future<UserProfile> updateMyProfile(
    Session session, {
    required String displayName,
    String? neighborhood,
  }) async {
    final cleanName = displayName.trim();
    if (cleanName.length < 2 || cleanName.length > 80) {
      throw ArgumentError('Display name must be between 2 and 80 characters.');
    }

    final existing = await getOrCreateMyProfile(
      session,
      displayName: cleanName,
      neighborhood: neighborhood,
    );

    return UserProfile.db.updateRow(
      session,
      existing.copyWith(
        displayName: cleanName,
        neighborhood: _trimOrNull(neighborhood),
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Returns profile and contribution counts for the signed-in user.
  Future<UserStats> getMyStats(Session session) async {
    final auth = session.authenticated!;
    final profile = await getOrCreateMyProfile(session);

    final observationCount = await Observation.db.count(
      session,
      where: (t) => t.observerUserId.equals(auth.userIdentifier),
    );
    final verificationCount = await Verification.db.count(
      session,
      where: (t) => t.verifierUserId.equals(auth.userIdentifier),
    );
    final drainsCreatedCount = await DrainPoint.db.count(
      session,
      where: (t) => t.createdByUserId.equals(auth.userIdentifier),
    );

    return UserStats(
      profile: profile,
      observationCount: observationCount,
      verificationCount: verificationCount,
      drainsCreatedCount: drainsCreatedCount,
    );
  }

  /// Returns verification records submitted by the signed-in user.
  Future<List<Verification>> listMyVerifications(Session session) async {
    final auth = session.authenticated!;
    return Verification.db.find(
      session,
      where: (t) => t.verifierUserId.equals(auth.userIdentifier),
      orderBy: (t) => t.verifiedAt.desc(),
    );
  }

  String? _trimOrNull(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
