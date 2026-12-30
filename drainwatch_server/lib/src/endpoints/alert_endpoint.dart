import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/demo_seed_service.dart';

/// Endpoints for viewing, verifying, and resolving inspection alerts.
class AlertEndpoint extends Endpoint {
  /// Lists alerts enriched with drain metadata, latest analysis, and
  /// verification history.
  Future<List<AlertDetailItem>> listAlerts(
    Session session, {
    AlertStatus? statusFilter,
    bool includeSimulated = true,
  }) async {
    await DemoSeedService.ensureDemoDataSeeded(session);

    final alerts = await Alert.db.find(
      session,
      where: (t) {
        Expression expr = Constant.bool(true);
        if (statusFilter != null) {
          expr = expr & t.status.equals(statusFilter);
        }
        if (!includeSimulated) {
          expr = expr & t.isSimulated.equals(false);
        }
        return expr;
      },
      orderBy: (t) => t.createdAt.desc(),
    );

    if (alerts.isEmpty) return const [];

    final drainIds = alerts.map((a) => a.drainPointId).toSet();
    final drains = await DrainPoint.db.find(
      session,
      where: (t) => t.id.inSet(drainIds),
    );
    final drainMap = {for (final d in drains) d.id!: d};

    final analysisIds =
        alerts.map((a) => a.analysisId).whereType<int>().toSet();
    final analyses = analysisIds.isEmpty
        ? <AIAnalysis>[]
        : await AIAnalysis.db.find(
            session,
            where: (t) => t.id.inSet(analysisIds),
          );
    final analysisMap = {for (final a in analyses) a.id!: a};

    final alertIds = alerts.map((a) => a.id!).toSet();
    final verifications = await Verification.db.find(
      session,
      where: (t) => t.alertId.inSet(alertIds),
      orderBy: (t) => t.verifiedAt.desc(),
    );
    final verificationsByAlert = <int, List<Verification>>{};
    for (final v in verifications) {
      verificationsByAlert.putIfAbsent(v.alertId, () => []).add(v);
    }

    final result = <AlertDetailItem>[];
    for (final alert in alerts) {
      final drain = drainMap[alert.drainPointId];
      if (drain == null) continue;
      result.add(
        AlertDetailItem(
          alert: alert,
          drainPoint: drain,
          latestAnalysis:
              alert.analysisId != null ? analysisMap[alert.analysisId] : null,
          verifications: verificationsByAlert[alert.id] ?? const [],
        ),
      );
    }
    return result;
  }

  /// Returns a single enriched alert item.
  Future<AlertDetailItem> getAlertDetail(Session session, int alertId) async {
    final alert = await Alert.db.findById(session, alertId);
    if (alert == null) {
      throw StateError('Alert #$alertId not found.');
    }
    final drain = await DrainPoint.db.findById(session, alert.drainPointId);
    if (drain == null) {
      throw StateError('Drain point #${alert.drainPointId} not found.');
    }
    final analysis = alert.analysisId != null
        ? await AIAnalysis.db.findById(session, alert.analysisId!)
        : null;
    final verifications = await Verification.db.find(
      session,
      where: (t) => t.alertId.equals(alertId),
      orderBy: (t) => t.verifiedAt.desc(),
    );

    return AlertDetailItem(
      alert: alert,
      drainPoint: drain,
      latestAnalysis: analysis,
      verifications: verifications,
    );
  }

  /// Submits a human verification check against an alert.
  ///
  /// Any authenticated community member can submit field verification notes;
  /// verifier/admin roles immediately confirm or resolve the alert, while
  /// citizen checks transition open alerts to `underReview`.
  Future<Verification> verifyAlert(
    Session session, {
    required int alertId,
    required VerificationOutcome outcome,
    String? notes,
  }) async {
    final auth = session.authenticated;
    if (auth == null) {
      throw StateError('Please sign in to submit a verification.');
    }

    final alert = await Alert.db.findById(session, alertId);
    if (alert == null) {
      throw StateError('Alert #$alertId not found.');
    }

    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(auth.userIdentifier),
    );
    final now = DateTime.now().toUtc();
    final isAuthorizedVerifier = profile != null &&
        (profile.role == UserRole.verifier || profile.role == UserRole.admin);

    final verification = await Verification.db.insertRow(
      session,
      Verification(
        alertId: alertId,
        drainPointId: alert.drainPointId,
        verifierUserId: auth.userIdentifier,
        verifierName: profile?.displayName ?? 'Community Verifier',
        outcome: outcome,
        notes: _trimOrNull(notes),
        verifiedAt: now,
        isSimulated: false,
      ),
    );

    // Update alert status transparently based on outcome & authorization.
    AlertStatus nextStatus = alert.status;
    DateTime? resolvedAt = alert.resolvedAt;
    String? resolvedBy = alert.resolvedByUserId;

    if (outcome == VerificationOutcome.confirmedClear ||
        outcome == VerificationOutcome.falsePositive) {
      if (isAuthorizedVerifier) {
        nextStatus = AlertStatus.resolved;
        resolvedAt = now;
        resolvedBy = auth.userIdentifier;
      } else {
        nextStatus = AlertStatus.underReview;
      }
    } else if (outcome == VerificationOutcome.confirmedBlocked ||
        outcome == VerificationOutcome.confirmedNeedsCleaning) {
      nextStatus =
          isAuthorizedVerifier ? AlertStatus.verified : AlertStatus.underReview;
    } else {
      nextStatus = AlertStatus.underReview;
    }

    await Alert.db.updateRow(
      session,
      alert.copyWith(
        status: nextStatus,
        updatedAt: now,
        resolvedAt: resolvedAt,
        resolvedByUserId: resolvedBy,
      ),
    );

    // Reflect confirmed clear status on the DrainPoint when resolved by verifier.
    if (nextStatus == AlertStatus.resolved &&
        outcome == VerificationOutcome.confirmedClear) {
      final drain = await DrainPoint.db.findById(session, alert.drainPointId);
      if (drain != null) {
        await DrainPoint.db.updateRow(
          session,
          drain.copyWith(
            currentStatus: DrainStatus.clear,
            updatedAt: now,
          ),
        );
      }
    }

    return verification;
  }

  /// Resolves or dismisses an alert with an explicit audit verification entry.
  ///
  /// Requires an authenticated `verifier` or `admin` profile (or the creator
  /// of the drain point in community-managed setups).
  Future<Alert> resolveAlert(
    Session session, {
    required int alertId,
    required AlertStatus newStatus,
    String? notes,
  }) async {
    final auth = session.authenticated;
    if (auth == null) {
      throw StateError('Please sign in to resolve an alert.');
    }

    if (newStatus != AlertStatus.resolved &&
        newStatus != AlertStatus.dismissed &&
        newStatus != AlertStatus.verified) {
      throw ArgumentError(
        'Status must be verified, resolved, or dismissed.',
      );
    }

    final alert = await Alert.db.findById(session, alertId);
    if (alert == null) {
      throw StateError('Alert #$alertId not found.');
    }

    final drain = await DrainPoint.db.findById(session, alert.drainPointId);
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(auth.userIdentifier),
    );

    final isVerifierOrAdmin = profile != null &&
        (profile.role == UserRole.verifier || profile.role == UserRole.admin);
    final isDrainOwner =
        drain != null && drain.createdByUserId == auth.userIdentifier;

    if (!isVerifierOrAdmin && !isDrainOwner) {
      throw StateError(
        'Only an authorized verifier, admin, or the drain creator can mark an alert as ${newStatus.name}. Submit a community verification note instead.',
      );
    }

    final now = DateTime.now().toUtc();
    final updated = await Alert.db.updateRow(
      session,
      alert.copyWith(
        status: newStatus,
        updatedAt: now,
        resolvedAt: (newStatus == AlertStatus.resolved ||
                newStatus == AlertStatus.dismissed)
            ? now
            : alert.resolvedAt,
        resolvedByUserId: auth.userIdentifier,
      ),
    );

    if (notes != null && notes.trim().isNotEmpty) {
      await Verification.db.insertRow(
        session,
        Verification(
          alertId: alertId,
          drainPointId: alert.drainPointId,
          verifierUserId: auth.userIdentifier,
          verifierName: profile?.displayName ?? 'Authorized Verifier',
          outcome: newStatus == AlertStatus.dismissed
              ? VerificationOutcome.falsePositive
              : (newStatus == AlertStatus.resolved
                  ? VerificationOutcome.confirmedClear
                  : VerificationOutcome.confirmedNeedsCleaning),
          notes: notes.trim(),
          verifiedAt: now,
          isSimulated: false,
        ),
      );
    }

    if (newStatus == AlertStatus.resolved && drain != null) {
      await DrainPoint.db.updateRow(
        session,
        drain.copyWith(
          currentStatus: DrainStatus.clear,
          updatedAt: now,
        ),
      );
    }

    return updated;
  }

  String? _trimOrNull(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
