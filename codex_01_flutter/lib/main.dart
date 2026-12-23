// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'client.dart';
import 'core/offline_store.dart';
import 'core/restore_theme.dart';
import 'features/auth/auth_screen.dart';
import 'features/home/main_hub_screen.dart';
import 'features/mission/mission_room_screen.dart';
import 'providers/mission_providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalOfflineStore.instance.initialize();
  await initializeClient();
  runApp(const ProviderScope(child: RestoreCrewApp()));
}

/// Root RestoreCrew application:
/// 1. Unauthenticated -> [AuthScreen] (Register -> Login, Online or Offline)
/// 2. Authenticated   -> [MainHubScreen] (Missions Hub, Nature Guide, Profile)
/// 3. In a room       -> [MissionRoomScreen] (Live Conservation Blitz)
class RestoreCrewApp extends ConsumerWidget {
  const RestoreCrewApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAuthenticated = ref.watch(authStateProvider);
    final activeSession = ref.watch(activeSessionProvider);

    Widget home;
    if (!isAuthenticated) {
      home = const AuthScreen();
    } else if (activeSession == null) {
      home = const MainHubScreen();
    } else {
      home = MissionRoomScreen(session: activeSession);
    }

    return MaterialApp(
      title: 'RestoreCrew',
      debugShowCheckedModeBanner: false,
      theme: buildRestoreTheme(),
      themeMode: ThemeMode.light,
      home: home,
    );
  }
}
