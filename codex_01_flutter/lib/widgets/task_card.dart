import 'package:codex_01_client/codex_01_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/category_style.dart';
import '../core/restore_theme.dart';

/// Displays one conservation zone task with live claim, field notes, host
/// delete, and completion controls.
class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.task,
    required this.missionStatus,
    required this.currentNickname,
    required this.isHost,
    required this.isBusy,
    required this.onClaim,
    required this.onRelease,
    required this.onComplete,
    this.onDelete,
  });

  final ConservationTask task;
  final MissionStatus missionStatus;
  final String currentNickname;
  final bool isHost;
  final bool isBusy;
  final VoidCallback onClaim;
  final VoidCallback onRelease;
  final VoidCallback onComplete;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final style = CategoryStyle.of(task.category);
    final isMine =
        task.claimedByNickname?.trim().toLowerCase() ==
        currentNickname.trim().toLowerCase();
    final isLive = missionStatus == MissionStatus.live;

    final (statusLabel, statusColor, statusBg) = switch (task.status) {
      TaskStatus.open => (
        'Open',
        RestoreColors.primary,
        RestoreColors.primarySoft,
      ),
      TaskStatus.claimed => (
        isMine ? 'Claimed by you' : 'Claimed by ${task.claimedByNickname}',
        RestoreColors.amber,
        RestoreColors.amberSoft,
      ),
      TaskStatus.completed => (
        'Restored · +${task.completedCount} ${task.unit}',
        RestoreColors.primaryDark,
        RestoreColors.primarySoft,
      ),
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: style.softColor,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(style.icon, size: 15, color: style.color),
                      const SizedBox(width: 6),
                      Text(
                        style.label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: style.color,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: statusBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    statusLabel,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: statusColor,
                    ),
                  ),
                ),
                if (isHost &&
                    task.status != TaskStatus.completed &&
                    missionStatus != MissionStatus.ended &&
                    onDelete != null)
                  IconButton(
                    tooltip: 'Remove task',
                    visualDensity: VisualDensity.compact,
                    onPressed: isBusy ? null : onDelete,
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      size: 18,
                      color: RestoreColors.textMuted,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.place_outlined,
                  size: 15,
                  color: RestoreColors.textMuted,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    task.zoneName,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: RestoreColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              task.title,
              style: const TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w700,
                color: RestoreColors.textPrimary,
              ),
            ),
            if (task.description.trim().isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                task.description,
                style: const TextStyle(
                  fontSize: 13.5,
                  height: 1.4,
                  color: RestoreColors.textSecondary,
                ),
              ),
            ],
            if (task.completionNote != null &&
                task.completionNote!.trim().isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: RestoreColors.primarySoft.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.notes_rounded,
                      size: 16,
                      color: RestoreColors.primaryDark,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Field note: ${task.completionNote!}',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: RestoreColors.primaryDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: RestoreColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Goal: ${task.targetCount} ${task.unit}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: RestoreColors.textPrimary,
                      ),
                    ),
                  ),
                  if (task.status == TaskStatus.completed)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.check_circle_rounded,
                          size: 18,
                          color: RestoreColors.primary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'By ${task.completedByNickname ?? "Crew"}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: RestoreColors.primaryDark,
                          ),
                        ),
                      ],
                    )
                  else if (!isLive)
                    Text(
                      missionStatus == MissionStatus.waiting
                          ? 'Starts when host begins'
                          : 'Mission ended',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: RestoreColors.textMuted,
                      ),
                    )
                  else if (task.status == TaskStatus.open)
                    FilledButton.icon(
                      onPressed: isBusy ? null : onClaim,
                      icon: const Icon(Icons.pan_tool_alt_outlined, size: 18),
                      label: const Text('Claim Zone'),
                    )
                  else if (isMine || isHost)
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton(
                          onPressed: isBusy ? null : onRelease,
                          child: const Text('Release'),
                        ),
                        FilledButton.icon(
                          onPressed: isBusy ? null : onComplete,
                          icon: const Icon(Icons.check_rounded, size: 18),
                          label: const Text('Log & Complete'),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
