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
import 'package:codex_01_client/src/protocol/greetings/greeting.dart'
    as _iebala5b;
import 'package:codex_01_client/src/protocol/restore_crew/models/crew_profile.dart'
    as _irkazzan;
import 'package:codex_01_client/src/protocol/restore_crew/models/mission_summary.dart'
    as _iasi8ep9;
import 'package:codex_01_client/src/protocol/restore_crew/models/room_snapshot.dart'
    as _i5e7y54s;
import 'package:codex_01_client/src/protocol/restore_crew/models/task_category.dart'
    as _ib45n7kx;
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

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_iebala5b.Greeting> hello(String name) =>
      caller.callServerEndpoint<_iebala5b.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Handles health pings, account registration, email/password login, and
/// authenticated user profiles for RestoreCrew.
/// {@category Endpoint}
class EndpointAccount extends _isc.EndpointRef {
  EndpointAccount(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'account';

  /// Lightweight connectivity check used by clients to show live server status.
  _ida.Future<bool> ping() => caller.callServerEndpoint<bool>(
    'account',
    'ping',
    {},
  );

  /// Registers a new user account without signing them in automatically so they
  /// can proceed through the login step.
  _ida.Future<_irkazzan.CrewProfile> register({
    required String fullName,
    required String email,
    required String password,
    required String bioRole,
  }) => caller.callServerEndpoint<_irkazzan.CrewProfile>(
    'account',
    'register',
    {
      'fullName': fullName,
      'email': email,
      'password': password,
      'bioRole': bioRole,
    },
  );

  /// Verifies [email] and [password] and returns a Serverpod [AuthSuccess]
  /// token for `client.auth.updateSignedInUser(...)`.
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'account',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Returns the currently authenticated user's profile and cumulative impact.
  _ida.Future<_irkazzan.CrewProfile> getMyProfile() =>
      caller.callServerEndpoint<_irkazzan.CrewProfile>(
        'account',
        'getMyProfile',
        {},
      );

  /// Updates the authenticated user's display name and conservation role.
  _ida.Future<_irkazzan.CrewProfile> updateProfile({
    required String fullName,
    required String bioRole,
  }) => caller.callServerEndpoint<_irkazzan.CrewProfile>(
    'account',
    'updateProfile',
    {
      'fullName': fullName,
      'bioRole': bioRole,
    },
  );
}

/// Manages authenticated RestoreCrew mission rooms, active mission discovery,
/// and live room state streaming.
/// {@category Endpoint}
class EndpointRoom extends _isc.EndpointRef {
  EndpointRoom(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'room';

  /// Lists recent and active conservation mission rooms so signed-in users
  /// can browse and join with one tap.
  _ida.Future<List<_iasi8ep9.MissionSummary>> listActiveMissions() =>
      caller.callServerEndpoint<List<_iasi8ep9.MissionSummary>>(
        'room',
        'listActiveMissions',
        {},
      );

  /// Creates a new conservation mission room with starter tasks and registers
  /// the authenticated user (or [hostNickname]) as host.
  _ida.Future<_i5e7y54s.RoomSnapshot> createRoom({
    required String title,
    required String locationName,
    String? hostNickname,
  }) => caller.callServerEndpoint<_i5e7y54s.RoomSnapshot>(
    'room',
    'createRoom',
    {
      'title': title,
      'locationName': locationName,
      'hostNickname': hostNickname,
    },
  );

  /// Joins an existing room with [joinCode] using the authenticated user's
  /// profile name (or [nickname]).
  _ida.Future<_i5e7y54s.RoomSnapshot> joinRoom({
    required String joinCode,
    String? nickname,
  }) => caller.callServerEndpoint<_i5e7y54s.RoomSnapshot>(
    'room',
    'joinRoom',
    {
      'joinCode': joinCode,
      'nickname': nickname,
    },
  );

  /// Returns the latest snapshot for a room (used for late joiners or refresh).
  _ida.Future<_i5e7y54s.RoomSnapshot> getRoomSnapshot(String joinCode) =>
      caller.callServerEndpoint<_i5e7y54s.RoomSnapshot>(
        'room',
        'getRoomSnapshot',
        {'joinCode': joinCode},
      );

  /// Transitions a mission from `waiting` to `live` (host only).
  _ida.Future<_i5e7y54s.RoomSnapshot> startMission({
    required String joinCode,
    required String actorNickname,
  }) => caller.callServerEndpoint<_i5e7y54s.RoomSnapshot>(
    'room',
    'startMission',
    {
      'joinCode': joinCode,
      'actorNickname': actorNickname,
    },
  );

  /// Ends a mission room cleanly so participants see the final impact summary
  /// (host only).
  _ida.Future<_i5e7y54s.RoomSnapshot> endMission({
    required String joinCode,
    required String actorNickname,
  }) => caller.callServerEndpoint<_i5e7y54s.RoomSnapshot>(
    'room',
    'endMission',
    {
      'joinCode': joinCode,
      'actorNickname': actorNickname,
    },
  );

  /// Streams real-time [RoomSnapshot] updates for [joinCode].
  _ida.Stream<_i5e7y54s.RoomSnapshot> watchRoom(String joinCode) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i5e7y54s.RoomSnapshot>,
        _i5e7y54s.RoomSnapshot
      >(
        'room',
        'watchRoom',
        {'joinCode': joinCode},
        {},
      );
}

/// Manages adding, deleting, claiming, releasing, and completing conservation
/// tasks in real time for authenticated users.
/// {@category Endpoint}
class EndpointTask extends _isc.EndpointRef {
  EndpointTask(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'task';

  /// Adds a new conservation task to the room (host only).
  _ida.Future<_i5e7y54s.RoomSnapshot> addTask({
    required String joinCode,
    required String actorNickname,
    required String zoneName,
    required String title,
    required String description,
    required _ib45n7kx.TaskCategory category,
    required int targetCount,
    required String unit,
  }) => caller.callServerEndpoint<_i5e7y54s.RoomSnapshot>(
    'task',
    'addTask',
    {
      'joinCode': joinCode,
      'actorNickname': actorNickname,
      'zoneName': zoneName,
      'title': title,
      'description': description,
      'category': category,
      'targetCount': targetCount,
      'unit': unit,
    },
  );

  /// Removes a non-completed task from the room (host only).
  _ida.Future<_i5e7y54s.RoomSnapshot> deleteTask({
    required String joinCode,
    required int taskId,
    required String actorNickname,
  }) => caller.callServerEndpoint<_i5e7y54s.RoomSnapshot>(
    'task',
    'deleteTask',
    {
      'joinCode': joinCode,
      'taskId': taskId,
      'actorNickname': actorNickname,
    },
  );

  /// Claims an open task for [nickname] while the mission is live.
  _ida.Future<_i5e7y54s.RoomSnapshot> claimTask({
    required String joinCode,
    required int taskId,
    required String nickname,
  }) => caller.callServerEndpoint<_i5e7y54s.RoomSnapshot>(
    'task',
    'claimTask',
    {
      'joinCode': joinCode,
      'taskId': taskId,
      'nickname': nickname,
    },
  );

  /// Releases a claimed task back to `open` (claimer or host only).
  _ida.Future<_i5e7y54s.RoomSnapshot> releaseTask({
    required String joinCode,
    required int taskId,
    required String nickname,
  }) => caller.callServerEndpoint<_i5e7y54s.RoomSnapshot>(
    'task',
    'releaseTask',
    {
      'joinCode': joinCode,
      'taskId': taskId,
      'nickname': nickname,
    },
  );

  /// Completes a task and records [impactAmount] + optional [completionNote].
  _ida.Future<_i5e7y54s.RoomSnapshot> completeTask({
    required String joinCode,
    required int taskId,
    required String nickname,
    required int impactAmount,
    String? completionNote,
  }) => caller.callServerEndpoint<_i5e7y54s.RoomSnapshot>(
    'task',
    'completeTask',
    {
      'joinCode': joinCode,
      'taskId': taskId,
      'nickname': nickname,
      'impactAmount': impactAmount,
      'completionNote': completionNote,
    },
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

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointAccount account = EndpointAccount(this);

  late final EndpointRoom room = EndpointRoom(this);

  late final EndpointTask task = EndpointTask(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'greeting': greeting,
    'account': account,
    'room': room,
    'task': task,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
