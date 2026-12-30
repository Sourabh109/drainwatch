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
import 'dart:typed_data' as _idt;
import 'package:drainwatch_server/src/generated/alert_status.dart' as _itffteuz;
import 'package:drainwatch_server/src/generated/drain_status.dart' as _ii5pps4j;
import 'package:drainwatch_server/src/generated/verification_outcome.dart'
    as _ide83z6i;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/alert_endpoint.dart' as _i7qz57d6;
import '../endpoints/drain_endpoint.dart' as _ik3qp6up;
import '../endpoints/observation_endpoint.dart' as _iniilj8k;
import '../endpoints/user_profile_endpoint.dart' as _i5r4pchv;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'alert': _i7qz57d6.AlertEndpoint()
        ..initialize(
          server,
          'alert',
          null,
        ),
      'drain': _ik3qp6up.DrainEndpoint()
        ..initialize(
          server,
          'drain',
          null,
        ),
      'observation': _iniilj8k.ObservationEndpoint()
        ..initialize(
          server,
          'observation',
          null,
        ),
      'userProfile': _i5r4pchv.UserProfileEndpoint()
        ..initialize(
          server,
          'userProfile',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['alert'] = _is.EndpointConnector(
      name: 'alert',
      endpoint: endpoints['alert']!,
      methodConnectors: {
        'listAlerts': _is.MethodConnector(
          name: 'listAlerts',
          params: {
            'statusFilter': _is.ParameterDescription(
              name: 'statusFilter',
              type: _is.getType<_itffteuz.AlertStatus?>(),
              nullable: true,
            ),
            'includeSimulated': _is.ParameterDescription(
              name: 'includeSimulated',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['alert'] as _i7qz57d6.AlertEndpoint).listAlerts(
                    session,
                    statusFilter: params['statusFilter'],
                    includeSimulated: params['includeSimulated'],
                  ),
        ),
        'getAlertDetail': _is.MethodConnector(
          name: 'getAlertDetail',
          params: {
            'alertId': _is.ParameterDescription(
              name: 'alertId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['alert'] as _i7qz57d6.AlertEndpoint)
                  .getAlertDetail(
                    session,
                    params['alertId'],
                  ),
        ),
        'verifyAlert': _is.MethodConnector(
          name: 'verifyAlert',
          params: {
            'alertId': _is.ParameterDescription(
              name: 'alertId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'outcome': _is.ParameterDescription(
              name: 'outcome',
              type: _is.getType<_ide83z6i.VerificationOutcome>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['alert'] as _i7qz57d6.AlertEndpoint).verifyAlert(
                    session,
                    alertId: params['alertId'],
                    outcome: params['outcome'],
                    notes: params['notes'],
                  ),
        ),
        'resolveAlert': _is.MethodConnector(
          name: 'resolveAlert',
          params: {
            'alertId': _is.ParameterDescription(
              name: 'alertId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'newStatus': _is.ParameterDescription(
              name: 'newStatus',
              type: _is.getType<_itffteuz.AlertStatus>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['alert'] as _i7qz57d6.AlertEndpoint).resolveAlert(
                    session,
                    alertId: params['alertId'],
                    newStatus: params['newStatus'],
                    notes: params['notes'],
                  ),
        ),
      },
    );
    connectors['drain'] = _is.EndpointConnector(
      name: 'drain',
      endpoint: endpoints['drain']!,
      methodConnectors: {
        'getSystemStatus': _is.MethodConnector(
          name: 'getSystemStatus',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['drain'] as _ik3qp6up.DrainEndpoint)
                  .getSystemStatus(session),
        ),
        'seedDemoData': _is.MethodConnector(
          name: 'seedDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['drain'] as _ik3qp6up.DrainEndpoint)
                  .seedDemoData(session),
        ),
        'listDrains': _is.MethodConnector(
          name: 'listDrains',
          params: {
            'includeSimulated': _is.ParameterDescription(
              name: 'includeSimulated',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'searchQuery': _is.ParameterDescription(
              name: 'searchQuery',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'statusFilter': _is.ParameterDescription(
              name: 'statusFilter',
              type: _is.getType<_ii5pps4j.DrainStatus?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['drain'] as _ik3qp6up.DrainEndpoint).listDrains(
                    session,
                    includeSimulated: params['includeSimulated'],
                    searchQuery: params['searchQuery'],
                    statusFilter: params['statusFilter'],
                  ),
        ),
        'getNearbyDrains': _is.MethodConnector(
          name: 'getNearbyDrains',
          params: {
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'radiusKm': _is.ParameterDescription(
              name: 'radiusKm',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'includeSimulated': _is.ParameterDescription(
              name: 'includeSimulated',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['drain'] as _ik3qp6up.DrainEndpoint)
                  .getNearbyDrains(
                    session,
                    params['latitude'],
                    params['longitude'],
                    radiusKm: params['radiusKm'],
                    includeSimulated: params['includeSimulated'],
                  ),
        ),
        'getDrainDetail': _is.MethodConnector(
          name: 'getDrainDetail',
          params: {
            'drainPointId': _is.ParameterDescription(
              name: 'drainPointId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['drain'] as _ik3qp6up.DrainEndpoint)
                  .getDrainDetail(
                    session,
                    params['drainPointId'],
                  ),
        ),
        'createDrainPoint': _is.MethodConnector(
          name: 'createDrainPoint',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'roadName': _is.ParameterDescription(
              name: 'roadName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'locality': _is.ParameterDescription(
              name: 'locality',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['drain'] as _ik3qp6up.DrainEndpoint)
                  .createDrainPoint(
                    session,
                    name: params['name'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    roadName: params['roadName'],
                    locality: params['locality'],
                    description: params['description'],
                  ),
        ),
        'updateDrainPoint': _is.MethodConnector(
          name: 'updateDrainPoint',
          params: {
            'drainPointId': _is.ParameterDescription(
              name: 'drainPointId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'roadName': _is.ParameterDescription(
              name: 'roadName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'locality': _is.ParameterDescription(
              name: 'locality',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['drain'] as _ik3qp6up.DrainEndpoint)
                  .updateDrainPoint(
                    session,
                    drainPointId: params['drainPointId'],
                    name: params['name'],
                    roadName: params['roadName'],
                    locality: params['locality'],
                    description: params['description'],
                  ),
        ),
        'getDashboardSummary': _is.MethodConnector(
          name: 'getDashboardSummary',
          params: {
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['drain'] as _ik3qp6up.DrainEndpoint)
                  .getDashboardSummary(
                    session,
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                  ),
        ),
      },
    );
    connectors['observation'] = _is.EndpointConnector(
      name: 'observation',
      endpoint: endpoints['observation']!,
      methodConnectors: {
        'submitObservation': _is.MethodConnector(
          name: 'submitObservation',
          params: {
            'drainPointId': _is.ParameterDescription(
              name: 'drainPointId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'imageBytes': _is.ParameterDescription(
              name: 'imageBytes',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
            'contentType': _is.ParameterDescription(
              name: 'contentType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'userNotes': _is.ParameterDescription(
              name: 'userNotes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'capturedAt': _is.ParameterDescription(
              name: 'capturedAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['observation'] as _iniilj8k.ObservationEndpoint)
                      .submitObservation(
                        session,
                        drainPointId: params['drainPointId'],
                        imageBytes: params['imageBytes'],
                        contentType: params['contentType'],
                        latitude: params['latitude'],
                        longitude: params['longitude'],
                        userNotes: params['userNotes'],
                        capturedAt: params['capturedAt'],
                      ),
        ),
        'getObservationHistory': _is.MethodConnector(
          name: 'getObservationHistory',
          params: {
            'drainPointId': _is.ParameterDescription(
              name: 'drainPointId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['observation'] as _iniilj8k.ObservationEndpoint)
                      .getObservationHistory(
                        session,
                        params['drainPointId'],
                      ),
        ),
        'getObservationPhotoUrl': _is.MethodConnector(
          name: 'getObservationPhotoUrl',
          params: {
            'storagePath': _is.ParameterDescription(
              name: 'storagePath',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['observation'] as _iniilj8k.ObservationEndpoint)
                      .getObservationPhotoUrl(
                        session,
                        params['storagePath'],
                      ),
        ),
        'getObservationPhotoBytes': _is.MethodConnector(
          name: 'getObservationPhotoBytes',
          params: {
            'storagePath': _is.ParameterDescription(
              name: 'storagePath',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['observation'] as _iniilj8k.ObservationEndpoint)
                      .getObservationPhotoBytes(
                        session,
                        params['storagePath'],
                      ),
        ),
      },
    );
    connectors['userProfile'] = _is.EndpointConnector(
      name: 'userProfile',
      endpoint: endpoints['userProfile']!,
      methodConnectors: {
        'getOrCreateMyProfile': _is.MethodConnector(
          name: 'getOrCreateMyProfile',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'neighborhood': _is.ParameterDescription(
              name: 'neighborhood',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .getOrCreateMyProfile(
                        session,
                        displayName: params['displayName'],
                        neighborhood: params['neighborhood'],
                        email: params['email'],
                      ),
        ),
        'updateMyProfile': _is.MethodConnector(
          name: 'updateMyProfile',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'neighborhood': _is.ParameterDescription(
              name: 'neighborhood',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .updateMyProfile(
                        session,
                        displayName: params['displayName'],
                        neighborhood: params['neighborhood'],
                      ),
        ),
        'getMyStats': _is.MethodConnector(
          name: 'getMyStats',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .getMyStats(session),
        ),
        'listMyVerifications': _is.MethodConnector(
          name: 'listMyVerifications',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .listMyVerifications(session),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
