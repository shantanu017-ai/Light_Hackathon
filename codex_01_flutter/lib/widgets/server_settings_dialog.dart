// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../client.dart';
import '../core/restore_theme.dart';
import '../providers/mission_providers.dart';

/// Lets users on any phone or browser switch between Online Serverpod (LAN IP,
/// localhost, or Serverpod Cloud URL) and Offline On-Device Mode.
Future<void> showServerSettingsDialog(
  BuildContext context,
  WidgetRef ref,
) {
  final controller = TextEditingController(text: activeServerUrl);
  var isOffline = ref.read(offlineModeProvider);
  var isTesting = false;
  String? statusText;
  bool? testSuccess;

  return showDialog<void>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        backgroundColor: RestoreColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: const Text(
          'Connection & Offline Mode',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        content: SingleChildScrollView(
          child: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  value: isOffline,
                  activeTrackColor: RestoreColors.primary,
                  title: const Text(
                    'Work Offline on This Device',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text(
                    'Run RestoreCrew locally without internet or a server.',
                    style: TextStyle(fontSize: 12.5),
                  ),
                  onChanged: (value) {
                    setState(() {
                      isOffline = value;
                      statusText = null;
                    });
                  },
                ),
                const Divider(height: 20),
                if (!isOffline) ...[
                  const Text(
                    'Serverpod API URL',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: RestoreColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.url,
                    decoration: const InputDecoration(
                      hintText:
                          'http://192.168.1.10:8080 or https://...api.serverpod.space',
                      prefixIcon: Icon(Icons.dns_outlined),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Tip: On a separate phone on the same Wi-Fi/hotspot, enter your laptop IP (e.g. http://10.40.89.44:8080) or your Serverpod Cloud URL.',
                    style: TextStyle(
                      fontSize: 12,
                      color: RestoreColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        label: const Text('Localhost (Chrome/USB)'),
                        onPressed: () {
                          controller.text = 'http://localhost:8080/';
                        },
                      ),
                      ActionChip(
                        label: const Text('Reset Default'),
                        onPressed: () async {
                          final url = await resetClientToDefaultUrl();
                          controller.text = url;
                        },
                      ),
                    ],
                  ),
                ] else ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: RestoreColors.primarySoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Offline mode stores your account, mission rooms, zone claims, and nature impact directly on this phone—zero network required.',
                      style: TextStyle(
                        fontSize: 13,
                        color: RestoreColors.primaryDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
                if (statusText != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: (testSuccess ?? false)
                          ? RestoreColors.primarySoft
                          : RestoreColors.dangerSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      statusText!,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: (testSuccess ?? false)
                            ? RestoreColors.primaryDark
                            : RestoreColors.danger,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        actions: [
          OutlinedButton(
            onPressed: isTesting
                ? null
                : () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: isTesting
                ? null
                : () async {
                    setState(() {
                      isTesting = true;
                      statusText = null;
                    });
                    if (isOffline) {
                      await ref
                          .read(offlineModeProvider.notifier)
                          .setOffline(true);
                      if (dialogContext.mounted) {
                        Navigator.of(dialogContext).pop();
                      }
                      return;
                    }
                    await reconfigureClient(controller.text);
                    await ref
                        .read(offlineModeProvider.notifier)
                        .setOffline(false);
                    try {
                      final ok = await client.account.ping().timeout(
                        const Duration(seconds: 4),
                      );
                      if (ok) {
                        ref.invalidate(serverHealthProvider);
                        if (dialogContext.mounted) {
                          Navigator.of(dialogContext).pop();
                        }
                        return;
                      }
                    } catch (_) {}
                    if (!context.mounted) return;
                    ref.invalidate(serverHealthProvider);
                    setState(() {
                      isTesting = false;
                      testSuccess = false;
                      statusText =
                          'Saved URL (${activeServerUrl}), but server did not respond. Check Wi-Fi/URL or switch to Offline Mode.';
                    });
                  },
            child: Text(
              isTesting
                  ? 'Connecting...'
                  : (isOffline ? 'Use Offline Mode' : 'Save & Connect'),
            ),
          ),
        ],
      ),
    ),
  );
}
