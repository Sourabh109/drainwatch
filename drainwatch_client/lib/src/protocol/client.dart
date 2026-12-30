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
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:drainwatch_client/src/protocol/alert.dart' as _iadu5gxk;
import 'package:drainwatch_client/src/protocol/alert_detail_item.dart'
    as _ilw9lan8;
import 'package:drainwatch_client/src/protocol/alert_status.dart' as _imjeoyiw;
import 'package:drainwatch_client/src/protocol/dashboard_summary.dart'
    as _iez1sjmy;
import 'package:drainwatch_client/src/protocol/drain_detail_bundle.dart'
    as _irbx5qyx;
import 'package:drainwatch_client/src/protocol/drain_point.dart' as _icocxl44;
import 'package:drainwatch_client/src/protocol/drain_status.dart' as _iy1hixl5;
import 'package:drainwatch_client/src/protocol/drain_timeline_entry.dart'
    as _isgn6lfx;
import 'package:drainwatch_client/src/protocol/greetings/greeting.dart'
    as _i9bdf6uo;
import 'package:drainwatch_client/src/protocol/observation_submission_result.dart'
    as _i04xrq0q;
import 'package:drainwatch_client/src/protocol/system_status.dart' as _ixnwhg52;
import 'package:drainwatch_client/src/protocol/user_profile.dart' as _iquu4x9h;
import 'package:drainwatch_client/src/protocol/user_stats.dart' as _i7xr1a0q;
import 'package:drainwatch_client/src/protocol/verification.dart' as _iw6jc3qi;
import 'package:drainwatch_client/src/protocol/verification_outcome.dart'
    as _iqgyvn8q;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Endpoints for viewing, verifying, and resolving inspection alerts.
/// {@category Endpoint}
class EndpointAlert extends _isc.EndpointRef {
  EndpointAlert(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'alert';

  /// Lists alerts enriched with drain metadata, latest analysis, and
  /// verification history.
  _ida.Future<List<_ilw9lan8.AlertDetailItem>> listAlerts({
    _imjeoyiw.AlertStatus? statusFilter,
    required bool includeSimulated,
  }) => caller.callServerEndpoint<List<_ilw9lan8.AlertDetailItem>>(
    'alert',
    'listAlerts',
    {
      'statusFilter': statusFilter,
      'includeSimulated': includeSimulated,
    },
  );

  /// Returns a single enriched alert item.
  _ida.Future<_ilw9lan8.AlertDetailItem> getAlertDetail(int alertId) =>
      caller.callServerEndpoint<_ilw9lan8.AlertDetailItem>(
        'alert',
        'getAlertDetail',
        {'alertId': alertId},
      );

  /// Submits a human verification check against an alert.
  ///
  /// Any authenticated community member can submit field verification notes;
  /// verifier/admin roles immediately confirm or resolve the alert, while
  /// citizen checks transition open alerts to `underReview`.
  _ida.Future<_iw6jc3qi.Verification> verifyAlert({
    required int alertId,
    required _iqgyvn8q.VerificationOutcome outcome,
    String? notes,
  }) => caller.callServerEndpoint<_iw6jc3qi.Verification>(
    'alert',
    'verifyAlert',
    {
      'alertId': alertId,
      'outcome': outcome,
      'notes': notes,
    },
  );

  /// Resolves or dismisses an alert with an explicit audit verification entry.
  ///
  /// Requires an authenticated `verifier` or `admin` profile (or the creator
  /// of the drain point in community-managed setups).
  _ida.Future<_iadu5gxk.Alert> resolveAlert({
    required int alertId,
    required _imjeoyiw.AlertStatus newStatus,
    String? notes,
  }) => caller.callServerEndpoint<_iadu5gxk.Alert>(
    'alert',
    'resolveAlert',
    {
      'alertId': alertId,
      'newStatus': newStatus,
      'notes': notes,
    },
  );
}

/// Public read & authenticated write endpoints for DrainPoints and the Dashboard.
/// {@category Endpoint}
class EndpointDrain extends _isc.EndpointRef {
  EndpointDrain(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'drain';

  /// Returns honest backend status so the UI can clearly label Gemini vs
  /// development fallback mode.
  _ida.Future<_ixnwhg52.SystemStatus> getSystemStatus() =>
      caller.callServerEndpoint<_ixnwhg52.SystemStatus>(
        'drain',
        'getSystemStatus',
        {},
      );

  /// Idempotently seeds clearly labelled simulated demonstration data when the
  /// database is empty.
  _ida.Future<int> seedDemoData() => caller.callServerEndpoint<int>(
    'drain',
    'seedDemoData',
    {},
  );

  /// Lists monitored drain points with optional filtering.
  _ida.Future<List<_icocxl44.DrainPoint>> listDrains({
    required bool includeSimulated,
    String? searchQuery,
    _iy1hixl5.DrainStatus? statusFilter,
  }) => caller.callServerEndpoint<List<_icocxl44.DrainPoint>>(
    'drain',
    'listDrains',
    {
      'includeSimulated': includeSimulated,
      'searchQuery': searchQuery,
      'statusFilter': statusFilter,
    },
  );

  /// Discovers drains within [radiusKm] of the provided GPS coordinate using
  /// the Haversine formula, sorted closest first.
  _ida.Future<List<_icocxl44.DrainPoint>> getNearbyDrains(
    double latitude,
    double longitude, {
    required double radiusKm,
    required bool includeSimulated,
  }) => caller.callServerEndpoint<List<_icocxl44.DrainPoint>>(
    'drain',
    'getNearbyDrains',
    {
      'latitude': latitude,
      'longitude': longitude,
      'radiusKm': radiusKm,
      'includeSimulated': includeSimulated,
    },
  );

  /// Returns full Drain Memory bundle: drain metadata, timeline entries, alerts,
  /// and human verifications.
  _ida.Future<_irbx5qyx.DrainDetailBundle> getDrainDetail(int drainPointId) =>
      caller.callServerEndpoint<_irbx5qyx.DrainDetailBundle>(
        'drain',
        'getDrainDetail',
        {'drainPointId': drainPointId},
      );

  /// Creates a new monitored roadside drain point (authentication required).
  _ida.Future<_icocxl44.DrainPoint> createDrainPoint({
    required String name,
    required double latitude,
    required double longitude,
    String? roadName,
    String? locality,
    String? description,
  }) => caller.callServerEndpoint<_icocxl44.DrainPoint>(
    'drain',
    'createDrainPoint',
    {
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'roadName': roadName,
      'locality': locality,
      'description': description,
    },
  );

  /// Updates metadata for an existing drain point (authentication required).
  _ida.Future<_icocxl44.DrainPoint> updateDrainPoint({
    required int drainPointId,
    required String name,
    String? roadName,
    String? locality,
    String? description,
  }) => caller.callServerEndpoint<_icocxl44.DrainPoint>(
    'drain',
    'updateDrainPoint',
    {
      'drainPointId': drainPointId,
      'name': name,
      'roadName': roadName,
      'locality': locality,
      'description': description,
    },
  );

  /// Computes Home Dashboard KPIs, recent drains, recent condition changes,
  /// and nearby drains (sorted by distance when coordinates are supplied).
  _ida.Future<_iez1sjmy.DashboardSummary> getDashboardSummary({
    double? latitude,
    double? longitude,
  }) => caller.callServerEndpoint<_iez1sjmy.DashboardSummary>(
    'drain',
    'getDashboardSummary',
    {
      'latitude': latitude,
      'longitude': longitude,
    },
  );
}

/// Handles photo uploads, observation persistence, Gemini Vision analysis, and
/// Drain Memory historical comparisons.
/// {@category Endpoint}
class EndpointObservation extends _isc.EndpointRef {
  EndpointObservation(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'observation';

  /// Uploads a drain photograph, stores it in Serverpod Cloud Storage, fetches
  /// prior observations for that drain, runs structured AI analysis (or clearly
  /// labelled development fallback when no API key is configured), executes the
  /// Drain Memory comparison, and creates an inspection Alert if warranted.
  _ida.Future<_i04xrq0q.ObservationSubmissionResult> submitObservation({
    required int drainPointId,
    required _idt.ByteData imageBytes,
    required String contentType,
    required double latitude,
    required double longitude,
    String? userNotes,
    DateTime? capturedAt,
  }) => caller.callServerEndpoint<_i04xrq0q.ObservationSubmissionResult>(
    'observation',
    'submitObservation',
    {
      'drainPointId': drainPointId,
      'imageBytes': imageBytes,
      'contentType': contentType,
      'latitude': latitude,
      'longitude': longitude,
      'userNotes': userNotes,
      'capturedAt': capturedAt,
    },
  );

  /// Returns chronological Drain Memory history for a drain point (newest first).
  _ida.Future<List<_isgn6lfx.DrainTimelineEntry>> getObservationHistory(
    int drainPointId,
  ) => caller.callServerEndpoint<List<_isgn6lfx.DrainTimelineEntry>>(
    'observation',
    'getObservationHistory',
    {'drainPointId': drainPointId},
  );

  /// Returns a public URL for a stored observation photo when available.
  _ida.Future<String?> getObservationPhotoUrl(String storagePath) =>
      caller.callServerEndpoint<String?>(
        'observation',
        'getObservationPhotoUrl',
        {'storagePath': storagePath},
      );

  /// Returns stored photo bytes (supports local DatabaseCloudStorage fallback).
  _ida.Future<_idt.ByteData?> getObservationPhotoBytes(String storagePath) =>
      caller.callServerEndpoint<_idt.ByteData?>(
        'observation',
        'getObservationPhotoBytes',
        {'storagePath': storagePath},
      );
}

/// Manages authenticated user profiles, roles, and contribution statistics.
/// {@category Endpoint}
class EndpointUserProfile extends _isc.EndpointRef {
  EndpointUserProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'userProfile';

  /// Returns the signed-in user's profile, creating one on first access.
  _ida.Future<_iquu4x9h.UserProfile> getOrCreateMyProfile({
    String? displayName,
    String? neighborhood,
    String? email,
  }) => caller.callServerEndpoint<_iquu4x9h.UserProfile>(
    'userProfile',
    'getOrCreateMyProfile',
    {
      'displayName': displayName,
      'neighborhood': neighborhood,
      'email': email,
    },
  );

  /// Updates mutable profile fields (never allows self-elevation of role).
  _ida.Future<_iquu4x9h.UserProfile> updateMyProfile({
    required String displayName,
    String? neighborhood,
  }) => caller.callServerEndpoint<_iquu4x9h.UserProfile>(
    'userProfile',
    'updateMyProfile',
    {
      'displayName': displayName,
      'neighborhood': neighborhood,
    },
  );

  /// Returns profile and contribution counts for the signed-in user.
  _ida.Future<_i7xr1a0q.UserStats> getMyStats() =>
      caller.callServerEndpoint<_i7xr1a0q.UserStats>(
        'userProfile',
        'getMyStats',
        {},
      );

  /// Returns verification records submitted by the signed-in user.
  _ida.Future<List<_iw6jc3qi.Verification>> listMyVerifications() =>
      caller.callServerEndpoint<List<_iw6jc3qi.Verification>>(
        'userProfile',
        'listMyVerifications',
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i9bdf6uo.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i9bdf6uo.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAlert alert = EndpointAlert(this);

  late final EndpointDrain drain = EndpointDrain(this);

  late final EndpointObservation observation = EndpointObservation(this);

  late final EndpointUserProfile userProfile = EndpointUserProfile(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'alert': alert,
    'drain': drain,
    'observation': observation,
    'userProfile': userProfile,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
