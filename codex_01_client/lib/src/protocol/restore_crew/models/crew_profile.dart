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

abstract class CrewProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CrewProfile._({
    required this.email,
    required this.fullName,
    required this.bioRole,
    required this.missionsJoined,
    required this.tasksCompleted,
    required this.totalImpact,
    required this.joinedAt,
  });

  factory CrewProfile({
    required String email,
    required String fullName,
    required String bioRole,
    required int missionsJoined,
    required int tasksCompleted,
    required int totalImpact,
    required DateTime joinedAt,
  }) = _CrewProfileImpl;

  factory CrewProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return CrewProfile(
      email: jsonSerialization['email'] as String,
      fullName: jsonSerialization['fullName'] as String,
      bioRole: jsonSerialization['bioRole'] as String,
      missionsJoined: jsonSerialization['missionsJoined'] as int,
      tasksCompleted: jsonSerialization['tasksCompleted'] as int,
      totalImpact: jsonSerialization['totalImpact'] as int,
      joinedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
    );
  }

  String email;

  String fullName;

  String bioRole;

  int missionsJoined;

  int tasksCompleted;

  int totalImpact;

  DateTime joinedAt;

  /// Returns a shallow copy of this [CrewProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CrewProfile copyWith({
    String? email,
    String? fullName,
    String? bioRole,
    int? missionsJoined,
    int? tasksCompleted,
    int? totalImpact,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CrewProfile',
      'email': email,
      'fullName': fullName,
      'bioRole': bioRole,
      'missionsJoined': missionsJoined,
      'tasksCompleted': tasksCompleted,
      'totalImpact': totalImpact,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CrewProfile',
      'email': email,
      'fullName': fullName,
      'bioRole': bioRole,
      'missionsJoined': missionsJoined,
      'tasksCompleted': tasksCompleted,
      'totalImpact': totalImpact,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CrewProfileImpl extends CrewProfile {
  _CrewProfileImpl({
    required String email,
    required String fullName,
    required String bioRole,
    required int missionsJoined,
    required int tasksCompleted,
    required int totalImpact,
    required DateTime joinedAt,
  }) : super._(
         email: email,
         fullName: fullName,
         bioRole: bioRole,
         missionsJoined: missionsJoined,
         tasksCompleted: tasksCompleted,
         totalImpact: totalImpact,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [CrewProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CrewProfile copyWith({
    String? email,
    String? fullName,
    String? bioRole,
    int? missionsJoined,
    int? tasksCompleted,
    int? totalImpact,
    DateTime? joinedAt,
  }) {
    return CrewProfile(
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      bioRole: bioRole ?? this.bioRole,
      missionsJoined: missionsJoined ?? this.missionsJoined,
      tasksCompleted: tasksCompleted ?? this.tasksCompleted,
      totalImpact: totalImpact ?? this.totalImpact,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
