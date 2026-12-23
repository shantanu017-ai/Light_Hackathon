import 'dart:async';

import 'package:codex_01_client/codex_01_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'restore_theme.dart';

/// Visual styling and labels for each [TaskCategory].
class CategoryStyle {
  const CategoryStyle({
    required this.label,
    required this.shortLabel,
    required this.icon,
    required this.color,
    required this.softColor,
    required this.defaultUnit,
  });

  final String label;
  final String shortLabel;
  final IconData icon;
  final Color color;
  final Color softColor;
  final String defaultUnit;

  static CategoryStyle of(TaskCategory category) {
    switch (category) {
      case TaskCategory.waterSaplings:
        return const CategoryStyle(
          label: 'Sapling Care',
          shortLabel: 'Saplings',
          icon: Icons.water_drop_rounded,
          color: RestoreColors.secondary,
          softColor: RestoreColors.secondarySoft,
          defaultUnit: 'saplings',
        );
      case TaskCategory.clearPlastic:
        return const CategoryStyle(
          label: 'Plastic & Waste',
          shortLabel: 'Cleanup',
          icon: Icons.recycling_rounded,
          color: RestoreColors.primary,
          softColor: RestoreColors.primarySoft,
          defaultUnit: 'kg',
        );
      case TaskCategory.removeInvasive:
        return const CategoryStyle(
          label: 'Invasive Clearing',
          shortLabel: 'Invasives',
          icon: Icons.content_cut_rounded,
          color: RestoreColors.coral,
          softColor: RestoreColors.coralSoft,
          defaultUnit: 'patches',
        );
      case TaskCategory.mapNative:
        return const CategoryStyle(
          label: 'Native Flora',
          shortLabel: 'Native Flora',
          icon: Icons.local_florist_rounded,
          color: RestoreColors.plum,
          softColor: RestoreColors.plumSoft,
          defaultUnit: 'species',
        );
    }
  }
}

/// Returns true when [error] indicates an unreachable or timed-out server.
bool isNetworkConnectionError(Object error) {
  if (error is TimeoutException || error is ServerpodClientNetworkException) {
    return true;
  }
  final text = error.toString();
  return text.contains('SocketException') ||
      text.contains('ClientException') ||
      text.contains('Connection refused') ||
      text.contains('XMLHttpRequest error') ||
      text.contains('Failed to fetch') ||
      text.contains('Network is unreachable');
}

/// Maps any thrown endpoint/network exception into a clear user-facing message.
String friendlyError(Object error) {
  if (error is RestoreException) {
    return error.message;
  }
  if (isNetworkConnectionError(error)) {
    return 'Cannot reach the Serverpod server right now. '
        'You can continue in Offline Mode on this device or set your LAN/Cloud Server URL.';
  }
  if (error is ServerpodClientHttpException) {
    if (error.statusCode == 401 || error.statusCode == 403) {
      return 'Your session expired or requires login. Please sign in again.';
    }
    if (error.message.isNotEmpty) {
      return error.message;
    }
  }
  if (error is ServerpodClientException && error.message.isNotEmpty) {
    return error.message;
  }
  return error.toString().replaceFirst('Exception: ', '');
}
