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
import 'package:drainwatch_server/src/generated/alert_detail_item.dart'
    as _iu476c9n;
import 'package:drainwatch_server/src/generated/drain_point.dart' as _i0s4v4im;
import 'package:drainwatch_server/src/generated/drain_timeline_entry.dart'
    as _iq6hdb3j;
import 'package:drainwatch_server/src/generated/verification.dart' as _ipdotp17;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i2nim0aq.AIAnalysis>,
          _is.getType<_iqmz6gj4.Alert>,
          _is.getType<_ihujj6d1.AlertDetailItem>,
          _is.getType<_iqxe8ntr.AlertSeverity>,
          _is.getType<_icv0cc08.AlertStatus>,
          _is.getType<_ikttqbgn.ConditionTrend>,
          _is.getType<_ijes90i9.DashboardSummary>,
          _is.getType<_i7dq4sdt.DebrisLevel>,
          _is.getType<_iuv5sw5m.DrainDetailBundle>,
          _is.getType<_il02myq7.DrainPoint>,
          _is.getType<_iojyvmnk.DrainStatus>,
          _is.getType<_inecl8jy.DrainTimelineEntry>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_i940s25m.ImageQuality>,
          _is.getType<_iix7td33.Observation>,
          _is.getType<_i5takfam.ObservationSubmissionResult>,
          _is.getType<_id0kr65u.SystemStatus>,
          _is.getType<_ir2mn8w1.UserProfile>,
          _is.getType<_ir0y0iu6.UserRole>,
          _is.getType<_ivxemw1j.UserStats>,
          _is.getType<_i9gujso6.Verification>,
          _is.getType<_izmxfswt.VerificationOutcome>,
          _is.getType<_ihgqnd7g.VisibleWaterLevel>,
          _is.getType<_i2nim0aq.AIAnalysis?>,
          _is.getType<_iqmz6gj4.Alert?>,
          _is.getType<_ihujj6d1.AlertDetailItem?>,
          _is.getType<_iqxe8ntr.AlertSeverity?>,
          _is.getType<_icv0cc08.AlertStatus?>,
          _is.getType<_ikttqbgn.ConditionTrend?>,
          _is.getType<_ijes90i9.DashboardSummary?>,
          _is.getType<_i7dq4sdt.DebrisLevel?>,
          _is.getType<_iuv5sw5m.DrainDetailBundle?>,
          _is.getType<_il02myq7.DrainPoint?>,
          _is.getType<_iojyvmnk.DrainStatus?>,
          _is.getType<_inecl8jy.DrainTimelineEntry?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_i940s25m.ImageQuality?>,
          _is.getType<_iix7td33.Observation?>,
          _is.getType<_i5takfam.ObservationSubmissionResult?>,
          _is.getType<_id0kr65u.SystemStatus?>,
          _is.getType<_ir2mn8w1.UserProfile?>,
          _is.getType<_ir0y0iu6.UserRole?>,
          _is.getType<_ivxemw1j.UserStats?>,
          _is.getType<_i9gujso6.Verification?>,
          _is.getType<_izmxfswt.VerificationOutcome?>,
          _is.getType<_ihgqnd7g.VisibleWaterLevel?>,
          _is.getType<List<String>>,
          _is.getType<List<_i9gujso6.Verification>>,
          _is.getType<List<_il02myq7.DrainPoint>>,
          _is.getType<List<_inecl8jy.DrainTimelineEntry>>,
          _is.getType<List<_iqmz6gj4.Alert>>,
          _is.getType<List<_iu476c9n.AlertDetailItem>>,
          _is.getType<List<_i0s4v4im.DrainPoint>>,
          _is.getType<List<_iq6hdb3j.DrainTimelineEntry>>,
          _is.getType<List<_ipdotp17.Verification>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'ai_analysis',
      dartName: 'AIAnalysis',
      schema: 'public',
      module: 'drainwatch',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'observationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'drainPointId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'previousObservationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'provider',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'modelVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isSimulated',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'isFallbackAnalysis',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'suitableForAnalysis',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'debrisLevel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DebrisLevel',
        ),
        _isp.ColumnDefinition(
          name: 'visibleWater',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:VisibleWaterLevel',
        ),
        _isp.ColumnDefinition(
          name: 'blockageIndicators',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'imageQuality',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ImageQuality',
        ),
        _isp.ColumnDefinition(
          name: 'confidence',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'uncertaintyNotes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'observations',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'inspectionRecommended',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'conditionTrend',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ConditionTrend',
        ),
        _isp.ColumnDefinition(
          name: 'comparisonSummary',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'severityScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'scoringBreakdown',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'rawResponseJson',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ai_analysis_fk_0',
          columns: ['observationId'],
          referenceTable: 'observation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ai_analysis_fk_1',
          columns: ['drainPointId'],
          referenceTable: 'drain_point',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ai_analysis_observation_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'observationId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ai_analysis_drain_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'drainPointId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'alert',
      dartName: 'Alert',
      schema: 'public',
      module: 'drainwatch',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'drainPointId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'observationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'analysisId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'severity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AlertSeverity',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AlertStatus',
        ),
        _isp.ColumnDefinition(
          name: 'reasonCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isSimulated',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedByUserId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'alert_fk_0',
          columns: ['drainPointId'],
          referenceTable: 'drain_point',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'alert_drain_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'drainPointId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'alert_status_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'drain_point',
      dartName: 'DrainPoint',
      schema: 'public',
      module: 'drainwatch',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'roadName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'locality',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'currentStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DrainStatus',
        ),
        _isp.ColumnDefinition(
          name: 'latestConditionTrend',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ConditionTrend',
        ),
        _isp.ColumnDefinition(
          name: 'observationCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'lastObservedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'isSimulated',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdByUserId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'drain_point_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'drain_point_coords_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'latitude',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'longitude',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'drain_point_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'currentStatus',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'observation',
      dartName: 'Observation',
      schema: 'public',
      module: 'drainwatch',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'drainPointId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'observerUserId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'observerName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'photoStoragePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'photoContentType',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'photoBytesSize',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'userNotes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'capturedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'isSimulated',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'observation_fk_0',
          columns: ['drainPointId'],
          referenceTable: 'drain_point',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'observation_drain_captured_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'drainPointId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'capturedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_profile',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'drainwatch',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:UserRole',
        ),
        _isp.ColumnDefinition(
          name: 'neighborhood',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_profile_auth_uid_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'verification',
      dartName: 'Verification',
      schema: 'public',
      module: 'drainwatch',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'alertId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'drainPointId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'verifierUserId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'verifierName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:VerificationOutcome',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'isSimulated',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'verification_fk_0',
          columns: ['alertId'],
          referenceTable: 'alert',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'verification_fk_1',
          columns: ['drainPointId'],
          referenceTable: 'drain_point',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'verification_alert_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'alertId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'verification_drain_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'drainPointId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_i2nim0aq.AIAnalysis?>()) {
      return (data != null ? _i2nim0aq.AIAnalysis.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqmz6gj4.Alert?>()) {
      return (data != null ? _iqmz6gj4.Alert.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ihujj6d1.AlertDetailItem?>()) {
      return (data != null ? _ihujj6d1.AlertDetailItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqxe8ntr.AlertSeverity?>()) {
      return (data != null ? _iqxe8ntr.AlertSeverity.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icv0cc08.AlertStatus?>()) {
      return (data != null ? _icv0cc08.AlertStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikttqbgn.ConditionTrend?>()) {
      return (data != null ? _ikttqbgn.ConditionTrend.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7dq4sdt.DebrisLevel?>()) {
      return (data != null ? _i7dq4sdt.DebrisLevel.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuv5sw5m.DrainDetailBundle?>()) {
      return (data != null ? _iuv5sw5m.DrainDetailBundle.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_il02myq7.DrainPoint?>()) {
      return (data != null ? _il02myq7.DrainPoint.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iojyvmnk.DrainStatus?>()) {
      return (data != null ? _iojyvmnk.DrainStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inecl8jy.DrainTimelineEntry?>()) {
      return (data != null ? _inecl8jy.DrainTimelineEntry.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i940s25m.ImageQuality?>()) {
      return (data != null ? _i940s25m.ImageQuality.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iix7td33.Observation?>()) {
      return (data != null ? _iix7td33.Observation.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5takfam.ObservationSubmissionResult?>()) {
      return (data != null
              ? _i5takfam.ObservationSubmissionResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_id0kr65u.SystemStatus?>()) {
      return (data != null ? _id0kr65u.SystemStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir0y0iu6.UserRole?>()) {
      return (data != null ? _ir0y0iu6.UserRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivxemw1j.UserStats?>()) {
      return (data != null ? _ivxemw1j.UserStats.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9gujso6.Verification?>()) {
      return (data != null ? _i9gujso6.Verification.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izmxfswt.VerificationOutcome?>()) {
      return (data != null
              ? _izmxfswt.VerificationOutcome.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihgqnd7g.VisibleWaterLevel?>()) {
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
    if (t == List<_iu476c9n.AlertDetailItem>) {
      return (data as List)
              .map((e) => deserialize<_iu476c9n.AlertDetailItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i0s4v4im.DrainPoint>) {
      return (data as List)
              .map((e) => deserialize<_i0s4v4im.DrainPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_iq6hdb3j.DrainTimelineEntry>) {
      return (data as List)
              .map((e) => deserialize<_iq6hdb3j.DrainTimelineEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_ipdotp17.Verification>) {
      return (data as List)
              .map((e) => deserialize<_ipdotp17.Verification>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('drainwatch', this);
    _iacs.Protocol().registerHostProtocol('drainwatch', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i2nim0aq.AIAnalysis:
        return _i2nim0aq.AIAnalysis.t;
      case _iqmz6gj4.Alert:
        return _iqmz6gj4.Alert.t;
      case _il02myq7.DrainPoint:
        return _il02myq7.DrainPoint.t;
      case _iix7td33.Observation:
        return _iix7td33.Observation.t;
      case _ir2mn8w1.UserProfile:
        return _ir2mn8w1.UserProfile.t;
      case _i9gujso6.Verification:
        return _i9gujso6.Verification.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
