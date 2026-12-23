import 'dart:async';

import 'package:codex_01_client/codex_01_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../core/offline_store.dart';

const _rpcTimeout = Duration(seconds: 6);

/// Represents the current user's active mission room session on this device.
class ActiveSession {
  const ActiveSession({
    required this.joinCode,
    required this.nickname,
    required this.isHost,
    this.initialSnapshot,
  });

  final String joinCode;
  final String nickname;
  final bool isHost;
  final RoomSnapshot? initialSnapshot;
}

/// Filter tabs for the task list.
enum TaskFilter { all, open, mine, completed }

class OfflineModeNotifier extends Notifier<bool> {
  @override
  bool build() => LocalOfflineStore.instance.isOfflineMode;

  Future<void> setOffline(bool enabled) async {
    await LocalOfflineStore.instance.setOfflineMode(enabled);
    state = enabled;
    ref.read(activeSessionProvider.notifier).leaveSession();
    ref.read(authStateProvider.notifier).refresh();
    ref.invalidate(serverHealthProvider);
    ref.invalidate(myProfileProvider);
    ref.invalidate(activeMissionsProvider);
  }
}

class AuthStateNotifier extends Notifier<bool> {
  @override
  bool build() {
    void listener() => refresh();

    client.auth.authInfoListenable.addListener(listener);
    ref.onDispose(() {
      client.auth.authInfoListenable.removeListener(listener);
    });
    return _computeSignedIn();
  }

  bool _computeSignedIn() {
    if (LocalOfflineStore.instance.isOfflineMode) {
      return LocalOfflineStore.instance.isSignedIn;
    }
    return client.auth.isAuthenticated;
  }

  void refresh() {
    state = _computeSignedIn();
  }
}

class ActiveSessionNotifier extends Notifier<ActiveSession?> {
  @override
  ActiveSession? build() => null;

  void enterSession(ActiveSession session) {
    state = session;
  }

  void leaveSession() {
    state = null;
  }
}

class TaskFilterNotifier extends Notifier<TaskFilter> {
  @override
  TaskFilter build() => TaskFilter.all;

  void setFilter(TaskFilter filter) {
    state = filter;
  }
}

final offlineModeProvider = NotifierProvider<OfflineModeNotifier, bool>(
  OfflineModeNotifier.new,
);

final authStateProvider = NotifierProvider<AuthStateNotifier, bool>(
  AuthStateNotifier.new,
);

final activeSessionProvider =
    NotifierProvider<ActiveSessionNotifier, ActiveSession?>(
      ActiveSessionNotifier.new,
    );

final taskFilterProvider = NotifierProvider<TaskFilterNotifier, TaskFilter>(
  TaskFilterNotifier.new,
);

/// Pings the Serverpod backend when online, or returns true immediately in
/// offline mode.
final serverHealthProvider = FutureProvider.autoDispose<bool>((ref) async {
  final isOffline = ref.watch(offlineModeProvider);
  if (isOffline) return true;
  try {
    return await client.account.ping().timeout(const Duration(seconds: 4));
  } catch (_) {
    return false;
  }
});

/// Fetches the signed-in user's profile from Serverpod or [LocalOfflineStore].
final myProfileProvider = FutureProvider.autoDispose<CrewProfile?>((ref) async {
  final isSignedIn = ref.watch(authStateProvider);
  final isOffline = ref.watch(offlineModeProvider);
  if (!isSignedIn) return null;
  if (isOffline) {
    return LocalOfflineStore.instance.getMyProfile();
  }
  return client.account.getMyProfile().timeout(_rpcTimeout);
});

/// Fetches open/active conservation rooms from Serverpod or [LocalOfflineStore].
final activeMissionsProvider = FutureProvider.autoDispose<List<MissionSummary>>(
  (ref) async {
    final isSignedIn = ref.watch(authStateProvider);
    final isOffline = ref.watch(offlineModeProvider);
    if (!isSignedIn) return [];
    if (isOffline) {
      return LocalOfflineStore.instance.listActiveMissions();
    }
    return client.room.listActiveMissions().timeout(_rpcTimeout);
  },
);

/// Live stream of [RoomSnapshot] updates for [joinCode] (Serverpod WebSocket
/// online, or local broadcast stream offline).
final roomStreamProvider = StreamProvider.family
    .autoDispose<RoomSnapshot, String>((ref, joinCode) {
      final isOffline = ref.watch(offlineModeProvider);
      if (isOffline) {
        return LocalOfflineStore.instance.watchRoom(joinCode);
      }
      return client.room.watchRoom(joinCode);
    });

final missionActionsProvider = Provider<MissionActions>(
  (ref) => MissionActions(ref),
);

/// Unified actions service supporting both Serverpod Cloud/LAN and Offline
/// on-device execution.
class MissionActions {
  MissionActions(this._ref);

  final Ref _ref;

  bool get _isOffline => _ref.read(offlineModeProvider);

  Future<CrewProfile> register({
    required String fullName,
    required String email,
    required String password,
    required String bioRole,
  }) {
    if (_isOffline) {
      return LocalOfflineStore.instance.register(
        fullName: fullName,
        email: email,
        password: password,
        bioRole: bioRole,
      );
    }
    return client.account
        .register(
          fullName: fullName,
          email: email,
          password: password,
          bioRole: bioRole,
        )
        .timeout(_rpcTimeout);
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    if (_isOffline) {
      await LocalOfflineStore.instance.login(email: email, password: password);
      _ref.read(authStateProvider.notifier).refresh();
    } else {
      final authSuccess = await client.account
          .login(email: email, password: password)
          .timeout(_rpcTimeout);
      await client.auth.updateSignedInUser(authSuccess);
    }
    _ref.invalidate(myProfileProvider);
    _ref.invalidate(activeMissionsProvider);
  }

  Future<void> logout() async {
    _ref.read(activeSessionProvider.notifier).leaveSession();
    if (_isOffline) {
      await LocalOfflineStore.instance.logout();
      _ref.read(authStateProvider.notifier).refresh();
    } else {
      await client.auth.signOutDevice();
    }
    _ref.invalidate(myProfileProvider);
    _ref.invalidate(activeMissionsProvider);
  }

  Future<CrewProfile> updateProfile({
    required String fullName,
    required String bioRole,
  }) async {
    final updated = _isOffline
        ? await LocalOfflineStore.instance.updateProfile(
            fullName: fullName,
            bioRole: bioRole,
          )
        : await client.account
              .updateProfile(fullName: fullName, bioRole: bioRole)
              .timeout(_rpcTimeout);
    _ref.invalidate(myProfileProvider);
    return updated;
  }

  Future<void> createRoom({
    required String title,
    required String locationName,
    String? hostNickname,
  }) async {
    final snapshot = _isOffline
        ? await LocalOfflineStore.instance.createRoom(
            title: title,
            locationName: locationName,
            hostNickname: hostNickname,
          )
        : await client.room
              .createRoom(
                title: title,
                locationName: locationName,
                hostNickname: hostNickname,
              )
              .timeout(_rpcTimeout);

    _ref.read(taskFilterProvider.notifier).setFilter(TaskFilter.all);
    _ref.invalidate(activeMissionsProvider);
    _ref
        .read(activeSessionProvider.notifier)
        .enterSession(
          ActiveSession(
            joinCode: snapshot.room.joinCode,
            nickname: snapshot.room.hostNickname,
            isHost: true,
            initialSnapshot: snapshot,
          ),
        );
  }

  Future<void> joinRoom({
    required String joinCode,
    String? nickname,
  }) async {
    final snapshot = _isOffline
        ? await LocalOfflineStore.instance.joinRoom(
            joinCode: joinCode,
            nickname: nickname,
          )
        : await client.room
              .joinRoom(joinCode: joinCode, nickname: nickname)
              .timeout(_rpcTimeout);

    final resolvedName = (nickname != null && nickname.trim().isNotEmpty)
        ? nickname.trim()
        : (_ref.read(myProfileProvider).asData?.value?.fullName ??
              snapshot.participants.last.nickname);
    final isHost =
        snapshot.room.hostNickname.trim().toLowerCase() ==
        resolvedName.toLowerCase();
    _ref.read(taskFilterProvider.notifier).setFilter(TaskFilter.all);
    _ref.invalidate(activeMissionsProvider);
    _ref
        .read(activeSessionProvider.notifier)
        .enterSession(
          ActiveSession(
            joinCode: snapshot.room.joinCode,
            nickname: resolvedName,
            isHost: isHost,
            initialSnapshot: snapshot,
          ),
        );
  }

  Future<RoomSnapshot> startMission({
    required String joinCode,
    required String actorNickname,
  }) => _isOffline
      ? LocalOfflineStore.instance.startMission(
          joinCode: joinCode,
          actorNickname: actorNickname,
        )
      : client.room
            .startMission(joinCode: joinCode, actorNickname: actorNickname)
            .timeout(_rpcTimeout);

  Future<RoomSnapshot> endMission({
    required String joinCode,
    required String actorNickname,
  }) => _isOffline
      ? LocalOfflineStore.instance.endMission(
          joinCode: joinCode,
          actorNickname: actorNickname,
        )
      : client.room
            .endMission(joinCode: joinCode, actorNickname: actorNickname)
            .timeout(_rpcTimeout);

  Future<RoomSnapshot> addTask({
    required String joinCode,
    required String actorNickname,
    required String zoneName,
    required String title,
    required String description,
    required TaskCategory category,
    required int targetCount,
    required String unit,
  }) => _isOffline
      ? LocalOfflineStore.instance.addTask(
          joinCode: joinCode,
          actorNickname: actorNickname,
          zoneName: zoneName,
          title: title,
          description: description,
          category: category,
          targetCount: targetCount,
          unit: unit,
        )
      : client.task
            .addTask(
              joinCode: joinCode,
              actorNickname: actorNickname,
              zoneName: zoneName,
              title: title,
              description: description,
              category: category,
              targetCount: targetCount,
              unit: unit,
            )
            .timeout(_rpcTimeout);

  Future<RoomSnapshot> deleteTask({
    required String joinCode,
    required int taskId,
    required String actorNickname,
  }) => _isOffline
      ? LocalOfflineStore.instance.deleteTask(
          joinCode: joinCode,
          taskId: taskId,
          actorNickname: actorNickname,
        )
      : client.task
            .deleteTask(
              joinCode: joinCode,
              taskId: taskId,
              actorNickname: actorNickname,
            )
            .timeout(_rpcTimeout);

  Future<RoomSnapshot> claimTask({
    required String joinCode,
    required int taskId,
    required String nickname,
  }) => _isOffline
      ? LocalOfflineStore.instance.claimTask(
          joinCode: joinCode,
          taskId: taskId,
          nickname: nickname,
        )
      : client.task
            .claimTask(joinCode: joinCode, taskId: taskId, nickname: nickname)
            .timeout(_rpcTimeout);

  Future<RoomSnapshot> releaseTask({
    required String joinCode,
    required int taskId,
    required String nickname,
  }) => _isOffline
      ? LocalOfflineStore.instance.releaseTask(
          joinCode: joinCode,
          taskId: taskId,
          nickname: nickname,
        )
      : client.task
            .releaseTask(
              joinCode: joinCode,
              taskId: taskId,
              nickname: nickname,
            )
            .timeout(_rpcTimeout);

  Future<RoomSnapshot> completeTask({
    required String joinCode,
    required int taskId,
    required String nickname,
    required int impactAmount,
    String? completionNote,
  }) => _isOffline
      ? LocalOfflineStore.instance.completeTask(
          joinCode: joinCode,
          taskId: taskId,
          nickname: nickname,
          impactAmount: impactAmount,
          completionNote: completionNote,
        )
      : client.task
            .completeTask(
              joinCode: joinCode,
              taskId: taskId,
              nickname: nickname,
              impactAmount: impactAmount,
              completionNote: completionNote,
            )
            .timeout(_rpcTimeout);
}
