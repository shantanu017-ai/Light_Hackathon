import 'dart:async';

import 'package:codex_01_client/codex_01_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _serverUrlPrefKey = 'restore_crew_server_url';

late Client client;
late String activeServerUrl;

/// Normalizes a user-entered HTTP/HTTPS Serverpod API URL.
String normalizeServerUrl(String raw) {
  var trimmed = raw.trim();
  if (trimmed.isEmpty) return 'http://localhost:8080/';
  if (!trimmed.startsWith('http://') && !trimmed.startsWith('https://')) {
    trimmed = 'http://$trimmed';
  }
  if (!trimmed.endsWith('/')) {
    trimmed = '$trimmed/';
  }
  return trimmed;
}

/// Initializes the global Serverpod client using any saved device override
/// first, then falling back to `SERVER_URL` / `assets/config.json`.
Future<void> initializeClient() async {
  final prefs = await SharedPreferences.getInstance();
  final savedUrl = prefs.getString(_serverUrlPrefKey);
  final resolved = (savedUrl != null && savedUrl.trim().isNotEmpty)
      ? normalizeServerUrl(savedUrl)
      : normalizeServerUrl(await getServerUrl());

  activeServerUrl = resolved;
  client = _buildClient(resolved);
  unawaited(client.auth.initialize());
}

/// Updates the active Serverpod URL at runtime (essential for release APKs on
/// physical phones connecting to a LAN IP or Serverpod Cloud URL).
Future<String> reconfigureClient(String rawUrl) async {
  final normalized = normalizeServerUrl(rawUrl);
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(_serverUrlPrefKey, normalized);

  try {
    await client.closeStreamingMethodConnections(exception: null);
  } catch (_) {}

  activeServerUrl = normalized;
  client = _buildClient(normalized);
  await client.auth.initialize();
  return normalized;
}

/// Clears any custom URL override and reverts to `assets/config.json`.
Future<String> resetClientToDefaultUrl() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove(_serverUrlPrefKey);

  try {
    await client.closeStreamingMethodConnections(exception: null);
  } catch (_) {}

  final fallback = normalizeServerUrl(await getServerUrl());
  activeServerUrl = fallback;
  client = _buildClient(fallback);
  await client.auth.initialize();
  return fallback;
}

Client _buildClient(String url) {
  return Client(
      url,
      connectionTimeout: const Duration(seconds: 6),
    )
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
}
