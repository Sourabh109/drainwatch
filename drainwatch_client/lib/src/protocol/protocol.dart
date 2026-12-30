/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:drainwatch_client/src/protocol/alert_detail_item.dart'
    as _ilw9lan8;
import 'package:drainwatch_client/src/protocol/drain_point.dart' as _icocxl44;
import 'package:drainwatch_client/src/protocol/drain_timeline_entry.dart'
    as _isgn6lfx;
import 'package:drainwatch_client/src/protocol/verification.dart' as _iw6jc3qi;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'ai_analysis.dart' as _i2nim0aq;
import 'alert.dart' as _iqmz6gj4;
import 'alert_detail_item.dart' as _ihujj6d1;
import 'alert_severity.dart' as _iqxe8ntr;
import 'alert_status.dart' as _icv0cc08;
import 'condition_trend.dart' as _ikttqbgn;
import 'dashboard_summary.dart' as _ijes90i9;
import 'debris_level.dart' as _i7dq4sdt;
import 'drain_detail_bundle.dart' as _iuv5sw5m;
import 'drain_point.dart' as _il02myq7;
import 'drain_status.dart' as _iojyvmnk;
import 'drain_timeline_entry.dart' as _inecl8jy;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'image_quality.dart' as _i940s25m;
import 'observation.dart' as _iix7td33;
import 'observation_submission_result.dart' as _i5takfam;
import 'system_status.dart' as _id0kr65u;
import 'user_profile.dart' as _ir2mn8w1;
import 'user_role.dart' as _ir0y0iu6;
import 'user_stats.dart' as _ivxemw1j;
import 'verification.dart' as _i9gujso6;
import 'verification_outcome.dart' as _izmxfswt;
import 'visible_water_level.dart' as _ihgqnd7g;
export 'ai_analysis.dart';
export 'alert.dart';
export 'alert_detail_item.dart';
export 'alert_severity.dart';
export 'alert_status.dart';
export 'condition_trend.dart';
export 'dashboard_summary.dart';
export 'debris_level.dart';
export 'drain_detail_bundle.dart';
export 'drain_point.dart';
export 'drain_status.dart';
export 'drain_timeline_entry.dart';
export 'greetings/greeting.dart';
export 'image_quality.dart';
export 'observation.dart';
export 'observation_submission_result.dart';
export 'system_status.dart';
export 'user_profile.dart';
export 'user_role.dart';
export 'user_stats.dart';
export 'verification.dart';
export 'verification_outcome.dart';
export 'visible_water_level.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i2nim0aq.AIAnalysis>,
          _isc.getType<_iqmz6gj4.Alert>,
          _isc.getType<_ihujj6d1.AlertDetailItem>,
          _isc.getType<_iqxe8ntr.AlertSeverity>,
          _isc.getType<_icv0cc08.AlertStatus>,
          _isc.getType<_ikttqbgn.ConditionTrend>,
          _isc.getType<_ijes90i9.DashboardSummary>,
          _isc.getType<_i7dq4sdt.DebrisLevel>,
          _isc.getType<_iuv5sw5m.DrainDetailBundle>,
          _isc.getType<_il02myq7.DrainPoint>,
          _isc.getType<_iojyvmnk.DrainStatus>,
          _isc.getType<_inecl8jy.DrainTimelineEntry>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i940s25m.ImageQuality>,
          _isc.getType<_iix7td33.Observation>,
          _isc.getType<_i5takfam.ObservationSubmissionResult>,
          _isc.getType<_id0kr65u.SystemStatus>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_ir0y0iu6.UserRole>,
          _isc.getType<_ivxemw1j.UserStats>,
          _isc.getType<_i9gujso6.Verification>,
          _isc.getType<_izmxfswt.VerificationOutcome>,
          _isc.getType<_ihgqnd7g.VisibleWaterLevel>,
          _isc.getType<_i2nim0aq.AIAnalysis?>,
          _isc.getType<_iqmz6gj4.Alert?>,
          _isc.getType<_ihujj6d1.AlertDetailItem?>,
          _isc.getType<_iqxe8ntr.AlertSeverity?>,
          _isc.getType<_icv0cc08.AlertStatus?>,
          _isc.getType<_ikttqbgn.ConditionTrend?>,
          _isc.getType<_ijes90i9.DashboardSummary?>,
          _isc.getType<_i7dq4sdt.DebrisLevel?>,
          _isc.getType<_iuv5sw5m.DrainDetailBundle?>,
          _isc.getType<_il02myq7.DrainPoint?>,
          _isc.getType<_iojyvmnk.DrainStatus?>,
          _isc.getType<_inecl8jy.DrainTimelineEntry?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_i940s25m.ImageQuality?>,
          _isc.getType<_iix7td33.Observation?>,
          _isc.getType<_i5takfam.ObservationSubmissionResult?>,
          _isc.getType<_id0kr65u.SystemStatus?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<_ir0y0iu6.UserRole?>,
          _isc.getType<_ivxemw1j.UserStats?>,
          _isc.getType<_i9gujso6.Verification?>,
          _isc.getType<_izmxfswt.VerificationOutcome?>,
          _isc.getType<_ihgqnd7g.VisibleWaterLevel?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_i9gujso6.Verification>>,
          _isc.getType<List<_il02myq7.DrainPoint>>,
          _isc.getType<List<_inecl8jy.DrainTimelineEntry>>,
          _isc.getType<List<_iqmz6gj4.Alert>>,
          _isc.getType<List<_ilw9lan8.AlertDetailItem>>,
          _isc.getType<List<_icocxl44.DrainPoint>>,
          _isc.getType<List<_isgn6lfx.DrainTimelineEntry>>,
          _isc.getType<List<_iw6jc3qi.Verification>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AIAnalysis',
          'Alert',
          'AlertDetailItem',
          'AlertSeverity',
          'AlertStatus',
          'ConditionTrend',
          'DashboardSummary',
          'DebrisLevel',
          'DrainDetailBundle',
          'DrainPoint',
          'DrainStatus',
          'DrainTimelineEntry',
          'Greeting',
          'ImageQuality',
          'Observation',
          'ObservationSubmissionResult',
          'SystemStatus',
          'UserProfile',
          'UserRole',
          'UserStats',
          'Verification',
          'VerificationOutcome',
          'VisibleWaterLevel',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2nim0aq.AIAnalysis) {
      return _i2nim0aq.AIAnalysis.fromJson(data) as T;
    }
    if (t == _iqmz6gj4.Alert) {
      return _iqmz6gj4.Alert.fromJson(data) as T;
    }
    if (t == _ihujj6d1.AlertDetailItem) {
      return _ihujj6d1.AlertDetailItem.fromJson(data) as T;
    }
    if (t == _iqxe8ntr.AlertSeverity) {
      return _iqxe8ntr.AlertSeverity.fromJson(data) as T;
    }
    if (t == _icv0cc08.AlertStatus) {
      return _icv0cc08.AlertStatus.fromJson(data) as T;
    }
    if (t == _ikttqbgn.ConditionTrend) {
      return _ikttqbgn.ConditionTrend.fromJson(data) as T;
    }
    if (t == _ijes90i9.DashboardSummary) {
      return _ijes90i9.DashboardSummary.fromJson(data) as T;
    }
    if (t == _i7dq4sdt.DebrisLevel) {
      return _i7dq4sdt.DebrisLevel.fromJson(data) as T;
    }
    if (t == _iuv5sw5m.DrainDetailBundle) {
      return _iuv5sw5m.DrainDetailBundle.fromJson(data) as T;
    }
    if (t == _il02myq7.DrainPoint) {
      return _il02myq7.DrainPoint.fromJson(data) as T;
    }
    if (t == _iojyvmnk.DrainStatus) {
      return _iojyvmnk.DrainStatus.fromJson(data) as T;
    }
    if (t == _inecl8jy.DrainTimelineEntry) {
      return _inecl8jy.DrainTimelineEntry.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i940s25m.ImageQuality) {
      return _i940s25m.ImageQuality.fromJson(data) as T;
    }
    if (t == _iix7td33.Observation) {
      return _iix7td33.Observation.fromJson(data) as T;
    }
    if (t == _i5takfam.ObservationSubmissionResult) {
      return _i5takfam.ObservationSubmissionResult.fromJson(data) as T;
    }
    if (t == _id0kr65u.SystemStatus) {
      return _id0kr65u.SystemStatus.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _ir0y0iu6.UserRole) {
      return _ir0y0iu6.UserRole.fromJson(data) as T;
    }
    if (t == _ivxemw1j.UserStats) {
      return _ivxemw1j.UserStats.fromJson(data) as T;
    }
    if (t == _i9gujso6.Verification) {
      return _i9gujso6.Verification.fromJson(data) as T;
    }
    if (t == _izmxfswt.VerificationOutcome) {
      return _izmxfswt.VerificationOutcome.fromJson(data) as T;
    }
    if (t == _ihgqnd7g.VisibleWaterLevel) {
      return _ihgqnd7g.VisibleWaterLevel.fromJson(data) as T;
    }
    if (t == _isc.getType<_i2nim0aq.AIAnalysis?>()) {
      return (data != null ? _i2nim0aq.AIAnalysis.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqmz6gj4.Alert?>()) {
      return (data != null ? _iqmz6gj4.Alert.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihujj6d1.AlertDetailItem?>()) {
      return (data != null ? _ihujj6d1.AlertDetailItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqxe8ntr.AlertSeverity?>()) {
      return (data != null ? _iqxe8ntr.AlertSeverity.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icv0cc08.AlertStatus?>()) {
      return (data != null ? _icv0cc08.AlertStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikttqbgn.ConditionTrend?>()) {
      return (data != null ? _ikttqbgn.ConditionTrend.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7dq4sdt.DebrisLevel?>()) {
      return (data != null ? _i7dq4sdt.DebrisLevel.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuv5sw5m.DrainDetailBundle?>()) {
      return (data != null ? _iuv5sw5m.DrainDetailBundle.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_il02myq7.DrainPoint?>()) {
      return (data != null ? _il02myq7.DrainPoint.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iojyvmnk.DrainStatus?>()) {
      return (data != null ? _iojyvmnk.DrainStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inecl8jy.DrainTimelineEntry?>()) {
      return (data != null ? _inecl8jy.DrainTimelineEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i940s25m.ImageQuality?>()) {
      return (data != null ? _i940s25m.ImageQuality.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iix7td33.Observation?>()) {
      return (data != null ? _iix7td33.Observation.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5takfam.ObservationSubmissionResult?>()) {
      return (data != null
              ? _i5takfam.ObservationSubmissionResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_id0kr65u.SystemStatus?>()) {
      return (data != null ? _id0kr65u.SystemStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir0y0iu6.UserRole?>()) {
      return (data != null ? _ir0y0iu6.UserRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivxemw1j.UserStats?>()) {
      return (data != null ? _ivxemw1j.UserStats.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9gujso6.Verification?>()) {
      return (data != null ? _i9gujso6.Verification.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izmxfswt.VerificationOutcome?>()) {
      return (data != null
              ? _izmxfswt.VerificationOutcome.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihgqnd7g.VisibleWaterLevel?>()) {
      return (data != null ? _ihgqnd7g.VisibleWaterLevel.fromJson(data) : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i9gujso6.Verification>) {
      return (data as List)
              .map((e) => deserialize<_i9gujso6.Verification>(e))
              .toList()
          as T;
    }
    if (t == List<_il02myq7.DrainPoint>) {
      return (data as List)
              .map((e) => deserialize<_il02myq7.DrainPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_inecl8jy.DrainTimelineEntry>) {
      return (data as List)
              .map((e) => deserialize<_inecl8jy.DrainTimelineEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_iqmz6gj4.Alert>) {
      return (data as List).map((e) => deserialize<_iqmz6gj4.Alert>(e)).toList()
          as T;
    }
    if (t == List<_ilw9lan8.AlertDetailItem>) {
      return (data as List)
              .map((e) => deserialize<_ilw9lan8.AlertDetailItem>(e))
              .toList()
          as T;
    }
    if (t == List<_icocxl44.DrainPoint>) {
      return (data as List)
              .map((e) => deserialize<_icocxl44.DrainPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_isgn6lfx.DrainTimelineEntry>) {
      return (data as List)
              .map((e) => deserialize<_isgn6lfx.DrainTimelineEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_iw6jc3qi.Verification>) {
      return (data as List)
              .map((e) => deserialize<_iw6jc3qi.Verification>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2nim0aq.AIAnalysis => 'AIAnalysis',
      _iqmz6gj4.Alert => 'Alert',
      _ihujj6d1.AlertDetailItem => 'AlertDetailItem',
      _iqxe8ntr.AlertSeverity => 'AlertSeverity',
      _icv0cc08.AlertStatus => 'AlertStatus',
      _ikttqbgn.ConditionTrend => 'ConditionTrend',
      _ijes90i9.DashboardSummary => 'DashboardSummary',
      _i7dq4sdt.DebrisLevel => 'DebrisLevel',
      _iuv5sw5m.DrainDetailBundle => 'DrainDetailBundle',
      _il02myq7.DrainPoint => 'DrainPoint',
      _iojyvmnk.DrainStatus => 'DrainStatus',
      _inecl8jy.DrainTimelineEntry => 'DrainTimelineEntry',
      _izw8z7ou.Greeting => 'Greeting',
      _i940s25m.ImageQuality => 'ImageQuality',
      _iix7td33.Observation => 'Observation',
      _i5takfam.ObservationSubmissionResult => 'ObservationSubmissionResult',
      _id0kr65u.SystemStatus => 'SystemStatus',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ir0y0iu6.UserRole => 'UserRole',
      _ivxemw1j.UserStats => 'UserStats',
      _i9gujso6.Verification => 'Verification',
      _izmxfswt.VerificationOutcome => 'VerificationOutcome',
      _ihgqnd7g.VisibleWaterLevel => 'VisibleWaterLevel',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('drainwatch.', '');
    }

    switch (data) {
      case _i2nim0aq.AIAnalysis():
        return 'AIAnalysis';
      case _iqmz6gj4.Alert():
        return 'Alert';
      case _ihujj6d1.AlertDetailItem():
        return 'AlertDetailItem';
      case _iqxe8ntr.AlertSeverity():
        return 'AlertSeverity';
      case _icv0cc08.AlertStatus():
        return 'AlertStatus';
      case _ikttqbgn.ConditionTrend():
        return 'ConditionTrend';
      case _ijes90i9.DashboardSummary():
        return 'DashboardSummary';
      case _i7dq4sdt.DebrisLevel():
        return 'DebrisLevel';
      case _iuv5sw5m.DrainDetailBundle():
        return 'DrainDetailBundle';
      case _il02myq7.DrainPoint():
        return 'DrainPoint';
      case _iojyvmnk.DrainStatus():
        return 'DrainStatus';
      case _inecl8jy.DrainTimelineEntry():
        return 'DrainTimelineEntry';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i940s25m.ImageQuality():
        return 'ImageQuality';
      case _iix7td33.Observation():
        return 'Observation';
      case _i5takfam.ObservationSubmissionResult():
        return 'ObservationSubmissionResult';
      case _id0kr65u.SystemStatus():
        return 'SystemStatus';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
      case _ir0y0iu6.UserRole():
        return 'UserRole';
      case _ivxemw1j.UserStats():
        return 'UserStats';
      case _i9gujso6.Verification():
        return 'Verification';
      case _izmxfswt.VerificationOutcome():
        return 'VerificationOutcome';
      case _ihgqnd7g.VisibleWaterLevel():
        return 'VisibleWaterLevel';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AIAnalysis') {
      return deserialize<_i2nim0aq.AIAnalysis>(data['data']);
    }
    if (dataClassName == 'Alert') {
      return deserialize<_iqmz6gj4.Alert>(data['data']);
    }
    if (dataClassName == 'AlertDetailItem') {
      return deserialize<_ihujj6d1.AlertDetailItem>(data['data']);
    }
    if (dataClassName == 'AlertSeverity') {
      return deserialize<_iqxe8ntr.AlertSeverity>(data['data']);
    }
    if (dataClassName == 'AlertStatus') {
      return deserialize<_icv0cc08.AlertStatus>(data['data']);
    }
    if (dataClassName == 'ConditionTrend') {
      return deserialize<_ikttqbgn.ConditionTrend>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_ijes90i9.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'DebrisLevel') {
      return deserialize<_i7dq4sdt.DebrisLevel>(data['data']);
    }
    if (dataClassName == 'DrainDetailBundle') {
      return deserialize<_iuv5sw5m.DrainDetailBundle>(data['data']);
    }
    if (dataClassName == 'DrainPoint') {
      return deserialize<_il02myq7.DrainPoint>(data['data']);
    }
    if (dataClassName == 'DrainStatus') {
      return deserialize<_iojyvmnk.DrainStatus>(data['data']);
    }
    if (dataClassName == 'DrainTimelineEntry') {
      return deserialize<_inecl8jy.DrainTimelineEntry>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'ImageQuality') {
      return deserialize<_i940s25m.ImageQuality>(data['data']);
    }
    if (dataClassName == 'Observation') {
      return deserialize<_iix7td33.Observation>(data['data']);
    }
    if (dataClassName == 'ObservationSubmissionResult') {
      return deserialize<_i5takfam.ObservationSubmissionResult>(data['data']);
    }
    if (dataClassName == 'SystemStatus') {
      return deserialize<_id0kr65u.SystemStatus>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_ir0y0iu6.UserRole>(data['data']);
    }
    if (dataClassName == 'UserStats') {
      return deserialize<_ivxemw1j.UserStats>(data['data']);
    }
    if (dataClassName == 'Verification') {
      return deserialize<_i9gujso6.Verification>(data['data']);
    }
    if (dataClassName == 'VerificationOutcome') {
      return deserialize<_izmxfswt.VerificationOutcome>(data['data']);
    }
    if (dataClassName == 'VisibleWaterLevel') {
      return deserialize<_ihgqnd7g.VisibleWaterLevel>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('drainwatch', this);
    _iacc.Protocol().registerHostProtocol('drainwatch', this);
  }

  @override
  String getModuleName() => 'drainwatch';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
