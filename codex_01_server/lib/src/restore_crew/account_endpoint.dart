import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'restore_room_service.dart';

/// Handles health pings, account registration, email/password login, and
/// authenticated user profiles for RestoreCrew.
class AccountEndpoint extends Endpoint {
  static final _random = Random.secure();

  /// Lightweight connectivity check used by clients to show live server status.
  Future<bool> ping(Session session) async => true;

  /// Registers a new user account without signing them in automatically so they
  /// can proceed through the login step.
  Future<CrewProfile> register(
    Session session, {
    required String fullName,
    required String email,
    required String password,
    required String bioRole,
  }) async {
    final cleanName = RestoreRoomService.requireNonEmpty(fullName, 'Full name');
    final cleanEmail = email.trim().toLowerCase();
    final cleanRole = bioRole.trim().isEmpty ? 'Volunteer' : bioRole.trim();

    if (!_looksLikeEmail(cleanEmail)) {
      throw RestoreException(message: 'Please enter a valid email address.');
    }
    if (password.length < 6) {
      throw RestoreException(
        message: 'Password must be at least 6 characters long.',
      );
    }

    final existing = await CrewAccount.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (existing != null) {
      throw RestoreException(
        message: 'An account for $cleanEmail already exists. Please log in.',
      );
    }

    final salt = _generateSalt();
    final hash = _hashPassword(password, salt);
    final now = DateTime.now().toUtc();

    final created = await session.db.transaction((tx) async {
      final authUser = await AuthServices.instance.authUsers.create(
        session,
        transaction: tx,
      );
      await AuthServices.instance.userProfiles.createUserProfile(
        session,
        authUser.id,
        UserProfileData(
          userName: cleanName,
          fullName: cleanName,
          email: cleanEmail,
        ),
        transaction: tx,
      );
      return CrewAccount.db.insertRow(
        session,
        CrewAccount(
          authUserId: authUser.id,
          email: cleanEmail,
          fullName: cleanName,
          bioRole: cleanRole,
          passwordSalt: salt,
          passwordHash: hash,
          createdAt: now,
        ),
        transaction: tx,
      );
    });

    return CrewProfile(
      email: created.email,
      fullName: created.fullName,
      bioRole: created.bioRole,
      missionsJoined: 0,
      tasksCompleted: 0,
      totalImpact: 0,
      joinedAt: created.createdAt,
    );
  }

  /// Verifies [email] and [password] and returns a Serverpod [AuthSuccess]
  /// token for `client.auth.updateSignedInUser(...)`.
  Future<AuthSuccess> login(
    Session session, {
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    if (!_looksLikeEmail(cleanEmail) || password.isEmpty) {
      throw RestoreException(
        message: 'Enter your registered email and password.',
      );
    }

    final account = await CrewAccount.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (account == null) {
      throw RestoreException(
        message: 'No account found for $cleanEmail. Please register first.',
      );
    }

    final candidateHash = _hashPassword(password, account.passwordSalt);
    if (!_constantTimeEquals(candidateHash, account.passwordHash)) {
      throw RestoreException(message: 'Incorrect password. Please try again.');
    }

    return AuthServices.instance.tokenManager.issueToken(
      session,
      authUserId: account.authUserId,
      method: 'email_password',
    );
  }

  /// Returns the currently authenticated user's profile and cumulative impact.
  Future<CrewProfile> getMyProfile(Session session) async {
    final account = await RestoreRoomService.requireAccount(session);
    return _buildProfileWithStats(session, account);
  }

  /// Updates the authenticated user's display name and conservation role.
  Future<CrewProfile> updateProfile(
    Session session, {
    required String fullName,
    required String bioRole,
  }) async {
    final account = await RestoreRoomService.requireAccount(session);
    final cleanName = RestoreRoomService.requireNonEmpty(fullName, 'Full name');
    final cleanRole = bioRole.trim().isEmpty ? 'Volunteer' : bioRole.trim();

    final updated = await CrewAccount.db.updateRow(
      session,
      account.copyWith(fullName: cleanName, bioRole: cleanRole),
    );
    return _buildProfileWithStats(session, updated);
  }

  Future<CrewProfile> _buildProfileWithStats(
    Session session,
    CrewAccount account,
  ) async {
    final allParticipants = await Participant.db.find(session);
    final targetName = account.fullName.trim().toLowerCase();
    final matching = allParticipants.where(
      (p) => p.nickname.trim().toLowerCase() == targetName,
    );
    var missionsJoined = 0;
    var tasksCompleted = 0;
    var totalImpact = 0;
    for (final p in matching) {
      missionsJoined++;
      tasksCompleted += p.tasksCompleted;
      totalImpact += p.totalImpact;
    }

    return CrewProfile(
      email: account.email,
      fullName: account.fullName,
      bioRole: account.bioRole,
      missionsJoined: missionsJoined,
      tasksCompleted: tasksCompleted,
      totalImpact: totalImpact,
      joinedAt: account.createdAt,
    );
  }

  static bool _looksLikeEmail(String email) =>
      email.contains('@') && email.contains('.') && email.length >= 5;

  static String _generateSalt() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  static String _hashPassword(String password, String salt) {
    List<int> digest = utf8.encode('$salt:$password');
    for (var i = 0; i < 4000; i++) {
      digest = sha256.convert(digest).bytes;
    }
    return base64UrlEncode(digest);
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }
}
