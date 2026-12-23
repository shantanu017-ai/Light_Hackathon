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

abstract class CrewAccount
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CrewAccount._({
    this.id,
    required this.authUserId,
    required this.email,
    required this.fullName,
    required this.bioRole,
    required this.passwordSalt,
    required this.passwordHash,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory CrewAccount({
    int? id,
    required _isc.UuidValue authUserId,
    required String email,
    required String fullName,
    required String bioRole,
    required String passwordSalt,
    required String passwordHash,
    DateTime? createdAt,
  }) = _CrewAccountImpl;

  factory CrewAccount.fromJson(Map<String, dynamic> jsonSerialization) {
    return CrewAccount(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      email: jsonSerialization['email'] as String,
      fullName: jsonSerialization['fullName'] as String,
      bioRole: jsonSerialization['bioRole'] as String,
      passwordSalt: jsonSerialization['passwordSalt'] as String,
      passwordHash: jsonSerialization['passwordHash'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  String email;

  String fullName;

  String bioRole;

  String passwordSalt;

  String passwordHash;

  DateTime createdAt;

  /// Returns a shallow copy of this [CrewAccount]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CrewAccount copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    String? email,
    String? fullName,
    String? bioRole,
    String? passwordSalt,
    String? passwordHash,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CrewAccount',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'email': email,
      'fullName': fullName,
      'bioRole': bioRole,
      'passwordSalt': passwordSalt,
      'passwordHash': passwordHash,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CrewAccount',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'email': email,
      'fullName': fullName,
      'bioRole': bioRole,
      'passwordSalt': passwordSalt,
      'passwordHash': passwordHash,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CrewAccountImpl extends CrewAccount {
  _CrewAccountImpl({
    int? id,
    required _isc.UuidValue authUserId,
    required String email,
    required String fullName,
    required String bioRole,
    required String passwordSalt,
    required String passwordHash,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         email: email,
         fullName: fullName,
         bioRole: bioRole,
         passwordSalt: passwordSalt,
         passwordHash: passwordHash,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CrewAccount]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CrewAccount copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    String? email,
    String? fullName,
    String? bioRole,
    String? passwordSalt,
    String? passwordHash,
    DateTime? createdAt,
  }) {
    return CrewAccount(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      bioRole: bioRole ?? this.bioRole,
      passwordSalt: passwordSalt ?? this.passwordSalt,
      passwordHash: passwordHash ?? this.passwordHash,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
