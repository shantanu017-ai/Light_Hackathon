import 'package:codex_01_client/codex_01_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:codex_01/core/offline_store.dart';
import 'package:codex_01/core/restore_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:codex_01/features/auth/auth_screen.dart';
import 'package:codex_01/features/home/main_hub_screen.dart';
import 'package:codex_01/features/mission/mission_room_screen.dart';
import 'package:codex_01/providers/mission_providers.dart';

RoomSnapshot _sampleSnapshot() {
  final now = DateTime.utc(2026, 12, 23, 6, 30);
  return RoomSnapshot(
    room: MissionRoom(
      id: 1,
      joinCode: 'K7M4P',
      title: 'Cubbon Park Sapling & Cleanup Blitz',
      locationName: 'North Grove',
      hostNickname: 'Aarav',
      status: MissionStatus.live,
      createdAt: now,
    ),
    participants: [
      Participant(
        id: 1,
        roomId: 1,
        nickname: 'Aarav',
        isHost: true,
        tasksCompleted: 1,
        totalImpact: 15,
        joinedAt: now,
      ),
    ],
    tasks: [
      ConservationTask(
        id: 1,
        roomId: 1,
        zoneName: 'Zone A · North Sapling Grove',
        title: 'Water & mulch young native saplings',
        description: 'Give 2L of water per sapling.',
        category: TaskCategory.waterSaplings,
        targetCount: 15,
        completedCount: 0,
        unit: 'saplings',
        status: TaskStatus.claimed,
        claimedByNickname: 'Aarav',
        updatedAt: now,
      ),
      ConservationTask(
        id: 2,
        roomId: 1,
        zoneName: 'Zone B · Lakeside Path',
        title: 'Collect & sort single-use plastic litter',
        description: 'Gather bottles and wrappers.',
        category: TaskCategory.clearPlastic,
        targetCount: 12,
        completedCount: 12,
        unit: 'kg',
        status: TaskStatus.completed,
        claimedByNickname: 'Aarav',
        completedByNickname: 'Aarav',
        completionNote: 'Recycled 12 kg of PET bottles.',
        updatedAt: now,
      ),
    ],
    lastActivity: 'Aarav completed "Collect & sort plastic" (+12 kg)',
    recentEvents: ['Aarav completed "Collect & sort plastic" (+12 kg)'],
  );
}

CrewProfile _sampleProfile() => CrewProfile(
  email: 'aarav@restorecrew.org',
  fullName: 'Aarav',
  bioRole: 'Park Coordinator',
  missionsJoined: 2,
  tasksCompleted: 5,
  totalImpact: 64,
  joinedAt: DateTime.utc(2026, 12, 23),
);

void main() {
  testWidgets('AuthScreen renders cleanly on mobile and desktop viewports', (
    tester,
  ) async {
    Future<void> verifySize(Size size) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            serverHealthProvider.overrideWith((ref) async => true),
          ],
          child: MaterialApp(
            theme: buildRestoreTheme(),
            home: AuthScreen(key: UniqueKey()),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Log In'), findsOneWidget);
      expect(find.text('Register'), findsOneWidget);
      expect(find.text('LIVE'), findsOneWidget);
      expect(find.text('Server Connected'), findsOneWidget);
    }

    await verifySize(const Size(390, 844));
    await verifySize(const Size(1280, 800));
  });

  testWidgets(
    'MainHubScreen Missions and Nature Guide render cleanly on mobile and desktop',
    (tester) async {
      final profile = _sampleProfile();
      final sample = _sampleSnapshot();
      final summaries = [
        MissionSummary(
          room: sample.room,
          participantCount: 1,
          completedTaskCount: 1,
          totalTaskCount: 2,
        ),
      ];

      Future<void> verifySize(Size size, {required bool isWide}) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              myProfileProvider.overrideWith((ref) async => profile),
              activeMissionsProvider.overrideWith((ref) async => summaries),
            ],
            child: MaterialApp(
              theme: buildRestoreTheme(),
              home: MainHubScreen(key: UniqueKey()),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 250));

        expect(
          find.text('Coordinate. Restore. See Impact Live.'),
          findsOneWidget,
        );
        expect(find.text('Active & Recent Missions'), findsOneWidget);
        expect(find.text('Join Now'), findsOneWidget);

        await tester.tap(
          find.text(isWide ? 'Nature Guide & Info' : 'Nature Guide'),
        );
        await tester.pump(const Duration(milliseconds: 250));

        expect(
          find.text('Visual Field Guide · Preservation & Sustainable Use'),
          findsOneWidget,
        );
        expect(find.text('Host Saplings Mission'), findsOneWidget);
      }

      await verifySize(const Size(390, 844), isWide: false);
      await verifySize(const Size(1280, 800), isWide: true);
    },
  );

  testWidgets(
    'MissionRoomScreen renders cleanly on mobile and desktop viewports',
    (tester) async {
      final snapshot = _sampleSnapshot();
      final session = ActiveSession(
        joinCode: snapshot.room.joinCode,
        nickname: 'Aarav',
        isHost: true,
        initialSnapshot: snapshot,
      );

      Future<void> verifySize(Size size) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              roomStreamProvider(
                snapshot.room.joinCode,
              ).overrideWith((ref) => Stream.value(snapshot)),
            ],
            child: MaterialApp(
              theme: buildRestoreTheme(),
              home: MissionRoomScreen(key: UniqueKey(), session: session),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 250));

        expect(
          find.text('Water & mulch young native saplings'),
          findsOneWidget,
        );
        expect(find.text('Log & Complete'), findsOneWidget);
      }

      await verifySize(const Size(390, 844));
      await verifySize(const Size(1280, 800));
    },
  );

  test(
    'LocalOfflineStore supports full offline register, login, and mission flow',
    () async {
      SharedPreferences.setMockInitialValues({});
      final store = LocalOfflineStore.instance;
      await store.initialize();
      await store.setOfflineMode(true);

      final reg = await store.register(
        fullName: 'Swayam',
        email: 'swayam@gmail.com',
        password: 'password123',
        bioRole: 'Volunteer',
      );
      expect(reg.fullName, 'Swayam');

      await store.login(email: 'swayam@gmail.com', password: 'password123');
      expect(store.isSignedIn, isTrue);

      final created = await store.createRoom(
        title: 'Offline Park Blitz',
        locationName: 'West Meadow',
      );
      final code = created.room.joinCode;
      expect(created.tasks.length, 4);

      final live = await store.startMission(
        joinCode: code,
        actorNickname: 'Swayam',
      );
      expect(live.room.status, MissionStatus.live);

      final taskId = live.tasks.first.id!;
      await store.claimTask(
        joinCode: code,
        taskId: taskId,
        nickname: 'Swayam',
      );
      final completed = await store.completeTask(
        joinCode: code,
        taskId: taskId,
        nickname: 'Swayam',
        impactAmount: 15,
        completionNote: 'Mulched 15 saplings offline.',
      );
      expect(completed.tasks.first.status, TaskStatus.completed);

      final profile = await store.getMyProfile();
      expect(profile.tasksCompleted, 1);
      expect(profile.totalImpact, 15);
    },
  );
}
