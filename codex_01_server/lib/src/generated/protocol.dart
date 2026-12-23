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
import 'package:codex_01_server/src/generated/restore_crew/models/mission_summary.dart'
    as _ihuduorv;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'restore_crew/models/conservation_task.dart' as _izmfm1wq;
import 'restore_crew/models/crew_account.dart' as _ii8gf9d7;
import 'restore_crew/models/crew_profile.dart' as _ingdih9i;
import 'restore_crew/models/mission_room.dart' as _i5tg4a4b;
import 'restore_crew/models/mission_status.dart' as _irxocd2o;
import 'restore_crew/models/mission_summary.dart' as _iukn2hr8;
import 'restore_crew/models/participant.dart' as _isou2trs;
import 'restore_crew/models/restore_exception.dart' as _ih1sw8dr;
import 'restore_crew/models/room_snapshot.dart' as _iqfxyh95;
import 'restore_crew/models/task_category.dart' as _ip5bvnxf;
import 'restore_crew/models/task_status.dart' as _iy4a95xd;
export 'greetings/greeting.dart';
export 'restore_crew/models/conservation_task.dart';
export 'restore_crew/models/crew_account.dart';
export 'restore_crew/models/crew_profile.dart';
export 'restore_crew/models/mission_room.dart';
export 'restore_crew/models/mission_status.dart';
export 'restore_crew/models/mission_summary.dart';
export 'restore_crew/models/participant.dart';
export 'restore_crew/models/restore_exception.dart';
export 'restore_crew/models/room_snapshot.dart';
export 'restore_crew/models/task_category.dart';
export 'restore_crew/models/task_status.dart';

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
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_izmfm1wq.ConservationTask>,
          _is.getType<_ii8gf9d7.CrewAccount>,
          _is.getType<_ingdih9i.CrewProfile>,
          _is.getType<_i5tg4a4b.MissionRoom>,
          _is.getType<_irxocd2o.MissionStatus>,
          _is.getType<_iukn2hr8.MissionSummary>,
          _is.getType<_isou2trs.Participant>,
          _is.getType<_ih1sw8dr.RestoreException>,
          _is.getType<_iqfxyh95.RoomSnapshot>,
          _is.getType<_ip5bvnxf.TaskCategory>,
          _is.getType<_iy4a95xd.TaskStatus>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_izmfm1wq.ConservationTask?>,
          _is.getType<_ii8gf9d7.CrewAccount?>,
          _is.getType<_ingdih9i.CrewProfile?>,
          _is.getType<_i5tg4a4b.MissionRoom?>,
          _is.getType<_irxocd2o.MissionStatus?>,
          _is.getType<_iukn2hr8.MissionSummary?>,
          _is.getType<_isou2trs.Participant?>,
          _is.getType<_ih1sw8dr.RestoreException?>,
          _is.getType<_iqfxyh95.RoomSnapshot?>,
          _is.getType<_ip5bvnxf.TaskCategory?>,
          _is.getType<_iy4a95xd.TaskStatus?>,
          _is.getType<List<_isou2trs.Participant>>,
          _is.getType<List<_izmfm1wq.ConservationTask>>,
          _is.getType<List<String>>,
          _is.getType<List<String>?>,
          _is.getType<List<_ihuduorv.MissionSummary>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'ConservationTask',
          'CrewAccount',
          'CrewProfile',
          'MissionRoom',
          'MissionStatus',
          'MissionSummary',
          'Participant',
          'RestoreException',
          'RoomSnapshot',
          'TaskCategory',
          'TaskStatus',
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
      name: 'conservation_task',
      dartName: 'ConservationTask',
      schema: 'public',
      module: 'codex_01',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'zoneName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TaskCategory',
        ),
        _isp.ColumnDefinition(
          name: 'targetCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'completedCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'unit',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TaskStatus',
          columnDefault: '\'open\'',
        ),
        _isp.ColumnDefinition(
          name: 'claimedByNickname',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'completedByNickname',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'completionNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'conservation_task_fk_0',
          columns: ['roomId'],
          referenceTable: 'mission_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'conservation_task_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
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
      name: 'crew_account',
      dartName: 'CrewAccount',
      schema: 'public',
      module: 'codex_01',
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
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'bioRole',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'passwordSalt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'passwordHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'crew_account_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'crew_account_auth_user_idx',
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
      name: 'mission_room',
      dartName: 'MissionRoom',
      schema: 'public',
      module: 'codex_01',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'joinCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'locationName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hostNickname',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MissionStatus',
          columnDefault: '\'waiting\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'mission_room_join_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'joinCode',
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
      name: 'participant',
      dartName: 'Participant',
      schema: 'public',
      module: 'codex_01',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'nickname',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isHost',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'tasksCompleted',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'totalImpact',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'participant_fk_0',
          columns: ['roomId'],
          referenceTable: 'mission_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'participant_room_nickname_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nickname',
            ),
          ],
          type: 'btree',
          isUnique: true,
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

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _izmfm1wq.ConservationTask) {
      return _izmfm1wq.ConservationTask.fromJson(data) as T;
    }
    if (t == _ii8gf9d7.CrewAccount) {
      return _ii8gf9d7.CrewAccount.fromJson(data) as T;
    }
    if (t == _ingdih9i.CrewProfile) {
      return _ingdih9i.CrewProfile.fromJson(data) as T;
    }
    if (t == _i5tg4a4b.MissionRoom) {
      return _i5tg4a4b.MissionRoom.fromJson(data) as T;
    }
    if (t == _irxocd2o.MissionStatus) {
      return _irxocd2o.MissionStatus.fromJson(data) as T;
    }
    if (t == _iukn2hr8.MissionSummary) {
      return _iukn2hr8.MissionSummary.fromJson(data) as T;
    }
    if (t == _isou2trs.Participant) {
      return _isou2trs.Participant.fromJson(data) as T;
    }
    if (t == _ih1sw8dr.RestoreException) {
      return _ih1sw8dr.RestoreException.fromJson(data) as T;
    }
    if (t == _iqfxyh95.RoomSnapshot) {
      return _iqfxyh95.RoomSnapshot.fromJson(data) as T;
    }
    if (t == _ip5bvnxf.TaskCategory) {
      return _ip5bvnxf.TaskCategory.fromJson(data) as T;
    }
    if (t == _iy4a95xd.TaskStatus) {
      return _iy4a95xd.TaskStatus.fromJson(data) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izmfm1wq.ConservationTask?>()) {
      return (data != null ? _izmfm1wq.ConservationTask.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ii8gf9d7.CrewAccount?>()) {
      return (data != null ? _ii8gf9d7.CrewAccount.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ingdih9i.CrewProfile?>()) {
      return (data != null ? _ingdih9i.CrewProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5tg4a4b.MissionRoom?>()) {
      return (data != null ? _i5tg4a4b.MissionRoom.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irxocd2o.MissionStatus?>()) {
      return (data != null ? _irxocd2o.MissionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iukn2hr8.MissionSummary?>()) {
      return (data != null ? _iukn2hr8.MissionSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isou2trs.Participant?>()) {
      return (data != null ? _isou2trs.Participant.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ih1sw8dr.RestoreException?>()) {
      return (data != null ? _ih1sw8dr.RestoreException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqfxyh95.RoomSnapshot?>()) {
      return (data != null ? _iqfxyh95.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ip5bvnxf.TaskCategory?>()) {
      return (data != null ? _ip5bvnxf.TaskCategory.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iy4a95xd.TaskStatus?>()) {
      return (data != null ? _iy4a95xd.TaskStatus.fromJson(data) : null) as T;
    }
    if (t == List<_isou2trs.Participant>) {
      return (data as List)
              .map((e) => deserialize<_isou2trs.Participant>(e))
              .toList()
          as T;
    }
    if (t == List<_izmfm1wq.ConservationTask>) {
      return (data as List)
              .map((e) => deserialize<_izmfm1wq.ConservationTask>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _is.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_ihuduorv.MissionSummary>) {
      return (data as List)
              .map((e) => deserialize<_ihuduorv.MissionSummary>(e))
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
      _izw8z7ou.Greeting => 'Greeting',
      _izmfm1wq.ConservationTask => 'ConservationTask',
      _ii8gf9d7.CrewAccount => 'CrewAccount',
      _ingdih9i.CrewProfile => 'CrewProfile',
      _i5tg4a4b.MissionRoom => 'MissionRoom',
      _irxocd2o.MissionStatus => 'MissionStatus',
      _iukn2hr8.MissionSummary => 'MissionSummary',
      _isou2trs.Participant => 'Participant',
      _ih1sw8dr.RestoreException => 'RestoreException',
      _iqfxyh95.RoomSnapshot => 'RoomSnapshot',
      _ip5bvnxf.TaskCategory => 'TaskCategory',
      _iy4a95xd.TaskStatus => 'TaskStatus',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('codex_01.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _izmfm1wq.ConservationTask():
        return 'ConservationTask';
      case _ii8gf9d7.CrewAccount():
        return 'CrewAccount';
      case _ingdih9i.CrewProfile():
        return 'CrewProfile';
      case _i5tg4a4b.MissionRoom():
        return 'MissionRoom';
      case _irxocd2o.MissionStatus():
        return 'MissionStatus';
      case _iukn2hr8.MissionSummary():
        return 'MissionSummary';
      case _isou2trs.Participant():
        return 'Participant';
      case _ih1sw8dr.RestoreException():
        return 'RestoreException';
      case _iqfxyh95.RoomSnapshot():
        return 'RoomSnapshot';
      case _ip5bvnxf.TaskCategory():
        return 'TaskCategory';
      case _iy4a95xd.TaskStatus():
        return 'TaskStatus';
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
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'ConservationTask') {
      return deserialize<_izmfm1wq.ConservationTask>(data['data']);
    }
    if (dataClassName == 'CrewAccount') {
      return deserialize<_ii8gf9d7.CrewAccount>(data['data']);
    }
    if (dataClassName == 'CrewProfile') {
      return deserialize<_ingdih9i.CrewProfile>(data['data']);
    }
    if (dataClassName == 'MissionRoom') {
      return deserialize<_i5tg4a4b.MissionRoom>(data['data']);
    }
    if (dataClassName == 'MissionStatus') {
      return deserialize<_irxocd2o.MissionStatus>(data['data']);
    }
    if (dataClassName == 'MissionSummary') {
      return deserialize<_iukn2hr8.MissionSummary>(data['data']);
    }
    if (dataClassName == 'Participant') {
      return deserialize<_isou2trs.Participant>(data['data']);
    }
    if (dataClassName == 'RestoreException') {
      return deserialize<_ih1sw8dr.RestoreException>(data['data']);
    }
    if (dataClassName == 'RoomSnapshot') {
      return deserialize<_iqfxyh95.RoomSnapshot>(data['data']);
    }
    if (dataClassName == 'TaskCategory') {
      return deserialize<_ip5bvnxf.TaskCategory>(data['data']);
    }
    if (dataClassName == 'TaskStatus') {
      return deserialize<_iy4a95xd.TaskStatus>(data['data']);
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
    _iais.Protocol().registerHostProtocol('codex_01', this);
    _iacs.Protocol().registerHostProtocol('codex_01', this);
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
      case _izmfm1wq.ConservationTask:
        return _izmfm1wq.ConservationTask.t;
      case _ii8gf9d7.CrewAccount:
        return _ii8gf9d7.CrewAccount.t;
      case _i5tg4a4b.MissionRoom:
        return _i5tg4a4b.MissionRoom.t;
      case _isou2trs.Participant:
        return _isou2trs.Participant.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'codex_01';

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
