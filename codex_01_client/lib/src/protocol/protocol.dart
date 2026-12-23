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
import 'package:codex_01_client/src/protocol/restore_crew/models/mission_summary.dart'
    as _iasi8ep9;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_izmfm1wq.ConservationTask>,
          _isc.getType<_ii8gf9d7.CrewAccount>,
          _isc.getType<_ingdih9i.CrewProfile>,
          _isc.getType<_i5tg4a4b.MissionRoom>,
          _isc.getType<_irxocd2o.MissionStatus>,
          _isc.getType<_iukn2hr8.MissionSummary>,
          _isc.getType<_isou2trs.Participant>,
          _isc.getType<_ih1sw8dr.RestoreException>,
          _isc.getType<_iqfxyh95.RoomSnapshot>,
          _isc.getType<_ip5bvnxf.TaskCategory>,
          _isc.getType<_iy4a95xd.TaskStatus>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_izmfm1wq.ConservationTask?>,
          _isc.getType<_ii8gf9d7.CrewAccount?>,
          _isc.getType<_ingdih9i.CrewProfile?>,
          _isc.getType<_i5tg4a4b.MissionRoom?>,
          _isc.getType<_irxocd2o.MissionStatus?>,
          _isc.getType<_iukn2hr8.MissionSummary?>,
          _isc.getType<_isou2trs.Participant?>,
          _isc.getType<_ih1sw8dr.RestoreException?>,
          _isc.getType<_iqfxyh95.RoomSnapshot?>,
          _isc.getType<_ip5bvnxf.TaskCategory?>,
          _isc.getType<_iy4a95xd.TaskStatus?>,
          _isc.getType<List<_isou2trs.Participant>>,
          _isc.getType<List<_izmfm1wq.ConservationTask>>,
          _isc.getType<List<String>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_iasi8ep9.MissionSummary>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izmfm1wq.ConservationTask?>()) {
      return (data != null ? _izmfm1wq.ConservationTask.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ii8gf9d7.CrewAccount?>()) {
      return (data != null ? _ii8gf9d7.CrewAccount.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ingdih9i.CrewProfile?>()) {
      return (data != null ? _ingdih9i.CrewProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5tg4a4b.MissionRoom?>()) {
      return (data != null ? _i5tg4a4b.MissionRoom.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irxocd2o.MissionStatus?>()) {
      return (data != null ? _irxocd2o.MissionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iukn2hr8.MissionSummary?>()) {
      return (data != null ? _iukn2hr8.MissionSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isou2trs.Participant?>()) {
      return (data != null ? _isou2trs.Participant.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ih1sw8dr.RestoreException?>()) {
      return (data != null ? _ih1sw8dr.RestoreException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqfxyh95.RoomSnapshot?>()) {
      return (data != null ? _iqfxyh95.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ip5bvnxf.TaskCategory?>()) {
      return (data != null ? _ip5bvnxf.TaskCategory.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iy4a95xd.TaskStatus?>()) {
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
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_iasi8ep9.MissionSummary>) {
      return (data as List)
              .map((e) => deserialize<_iasi8ep9.MissionSummary>(e))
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
    _iaic.Protocol().registerHostProtocol('codex_01', this);
    _iacc.Protocol().registerHostProtocol('codex_01', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
