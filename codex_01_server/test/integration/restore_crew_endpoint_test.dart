import 'package:codex_01_server/src/generated/protocol.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given RestoreCrew auth and mission endpoints', (
    sessionBuilder,
    endpoints,
  ) {
    setUpAll(() {
      sessionBuilder.build();
      AuthServices.set(tokenManagerBuilders: [JwtConfigFromPasswords()]);
    });
    test('unauthenticated callers cannot access mission rooms', () async {
      await expectLater(
        endpoints.room.listActiveMissions(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test(
      'full lifecycle: register, login, profile, create, join, start, claim, complete, delete, end',
      () async {
        expect(await endpoints.account.ping(sessionBuilder), isTrue);

        // Register Aarav and Maya.
        final aaravProfile = await endpoints.account.register(
          sessionBuilder,
          fullName: 'Aarav',
          email: 'aarav@restorecrew.org',
          password: 'password123',
          bioRole: 'Park Coordinator',
        );
        expect(aaravProfile.fullName, 'Aarav');

        await endpoints.account.register(
          sessionBuilder,
          fullName: 'Maya',
          email: 'maya@restorecrew.org',
          password: 'password123',
          bioRole: 'Volunteer',
        );

        // Wrong password fails.
        await expectLater(
          endpoints.account.login(
            sessionBuilder,
            email: 'aarav@restorecrew.org',
            password: 'wrongpass',
          ),
          throwsA(isA<RestoreException>()),
        );

        // Login returns AuthSuccess tokens.
        final aaravAuth = await endpoints.account.login(
          sessionBuilder,
          email: 'aarav@restorecrew.org',
          password: 'password123',
        );
        final mayaAuth = await endpoints.account.login(
          sessionBuilder,
          email: 'maya@restorecrew.org',
          password: 'password123',
        );

        final aaravSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            aaravAuth.authUserId.toString(),
            {},
          ),
        );
        final mayaSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            mayaAuth.authUserId.toString(),
            {},
          ),
        );

        // Host creates room and sees it in active missions directory.
        final created = await endpoints.room.createRoom(
          aaravSession,
          title: 'Cubbon Park Restore',
          locationName: 'North Grove',
        );
        expect(created.room.joinCode.length, 5);
        expect(created.room.status, MissionStatus.waiting);
        expect(created.tasks.length, 5);

        final directory = await endpoints.room.listActiveMissions(mayaSession);
        expect(directory.length, 1);
        expect(directory.first.room.joinCode, created.room.joinCode);

        final joinCode = created.room.joinCode;
        final joined = await endpoints.room.joinRoom(
          mayaSession,
          joinCode: joinCode.toLowerCase(),
        );
        expect(joined.participants.length, 2);

        final firstTaskId = joined.tasks.first.id!;
        final lastTaskId = joined.tasks.last.id!;

        // Host starts mission.
        final live = await endpoints.room.startMission(
          aaravSession,
          joinCode: joinCode,
          actorNickname: 'Aarav',
        );
        expect(live.room.status, MissionStatus.live);

        // Maya claims and completes first task with a field note.
        await endpoints.task.claimTask(
          mayaSession,
          joinCode: joinCode,
          taskId: firstTaskId,
          nickname: 'Maya',
        );

        final completed = await endpoints.task.completeTask(
          mayaSession,
          joinCode: joinCode,
          taskId: firstTaskId,
          nickname: 'Maya',
          impactAmount: 18,
          completionNote: 'Added dry leaf mulch around saplings.',
        );
        expect(completed.tasks.first.status, TaskStatus.completed);
        expect(
          completed.tasks.first.completionNote,
          'Added dry leaf mulch around saplings.',
        );

        // Profile stats reflect completed task.
        final mayaProfile = await endpoints.account.getMyProfile(mayaSession);
        expect(mayaProfile.missionsJoined, 1);
        expect(mayaProfile.tasksCompleted, 1);
        expect(mayaProfile.totalImpact, 18);

        final updatedMaya = await endpoints.account.updateProfile(
          mayaSession,
          fullName: 'Maya',
          bioRole: 'Tree Steward',
        );
        expect(updatedMaya.bioRole, 'Tree Steward');

        // Host deletes an unused open task.
        final afterDelete = await endpoints.task.deleteTask(
          aaravSession,
          joinCode: joinCode,
          taskId: lastTaskId,
          actorNickname: 'Aarav',
        );
        expect(afterDelete.tasks.length, 4);

        // Host ends the mission.
        final ended = await endpoints.room.endMission(
          aaravSession,
          joinCode: joinCode,
          actorNickname: 'Aarav',
        );
        expect(ended.room.status, MissionStatus.ended);
      },
    );
  });
}
