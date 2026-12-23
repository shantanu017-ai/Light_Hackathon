import 'package:codex_01_client/codex_01_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/category_style.dart';
import '../core/restore_theme.dart';

/// Shared live impact dashboard, crew leaderboard, and live activity feed.
class ImpactDashboard extends StatelessWidget {
  const ImpactDashboard({
    super.key,
    required this.snapshot,
    required this.currentNickname,
  });

  final RoomSnapshot snapshot;
  final String currentNickname;

  @override
  Widget build(BuildContext context) {
    final tasks = snapshot.tasks;
    final completedTasks = tasks
        .where((t) => t.status == TaskStatus.completed)
        .length;
    final claimedTasks = tasks
        .where((t) => t.status == TaskStatus.claimed)
        .length;
    final totalTasks = tasks.length;
    final progress = totalTasks == 0 ? 0.0 : completedTasks / totalTasks;

    final categoryTotals = <TaskCategory, int>{
      for (final category in TaskCategory.values) category: 0,
    };
    for (final task in tasks) {
      if (task.status == TaskStatus.completed) {
        categoryTotals[task.category] =
            (categoryTotals[task.category] ?? 0) + task.completedCount;
      }
    }

    final events = snapshot.recentEvents ?? const <String>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: RestoreColors.primarySoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.eco_rounded,
                        color: RestoreColors.primary,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Live Collective Impact',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '$completedTasks of $totalTasks zones restored · $claimedTasks active',
                            style: const TextStyle(
                              fontSize: 13,
                              color: RestoreColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${(progress * 100).round()}%',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: RestoreColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    backgroundColor: RestoreColors.surfaceMuted,
                    color: RestoreColors.primary,
                  ),
                ),
                const SizedBox(height: 18),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.75,
                  children: TaskCategory.values.map((category) {
                    final style = CategoryStyle.of(category);
                    final total = categoryTotals[category] ?? 0;
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: style.softColor.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: style.color.withValues(alpha: 0.16),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(style.icon, size: 16, color: style.color),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  style.shortLabel,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: style.color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '$total ${style.defaultUnit}',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: RestoreColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.groups_rounded,
                      color: RestoreColors.secondary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Crew Leaderboard (${snapshot.participants.length})',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (snapshot.participants.isEmpty)
                  const Text(
                    'Waiting for volunteers to join...',
                    style: TextStyle(color: RestoreColors.textSecondary),
                  )
                else
                  ...snapshot.participants.asMap().entries.map((entry) {
                    final index = entry.key;
                    final person = entry.value;
                    final isMe =
                        person.nickname.trim().toLowerCase() ==
                        currentNickname.trim().toLowerCase();
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isMe
                            ? RestoreColors.primarySoft.withValues(alpha: 0.7)
                            : RestoreColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isMe
                              ? RestoreColors.primary.withValues(alpha: 0.35)
                              : RestoreColors.border,
                        ),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor:
                                index == 0 && person.totalImpact > 0
                                ? RestoreColors.amberSoft
                                : RestoreColors.surface,
                            child: Text(
                              person.nickname.trim().isEmpty
                                  ? '?'
                                  : person.nickname.trim()[0].toUpperCase(),
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: index == 0 && person.totalImpact > 0
                                    ? RestoreColors.amber
                                    : RestoreColors.primaryDark,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 6,
                              children: [
                                Text(
                                  person.nickname,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                                if (isMe)
                                  const _MiniBadge(
                                    label: 'You',
                                    color: RestoreColors.primary,
                                    bg: Colors.white,
                                  ),
                                if (person.isHost)
                                  const _MiniBadge(
                                    label: 'Host',
                                    color: RestoreColors.secondary,
                                    bg: RestoreColors.secondarySoft,
                                  ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${person.tasksCompleted} done',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                '+${person.totalImpact} impact',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: RestoreColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
              ],
            ),
          ),
        ),
        if (events.isNotEmpty) ...[
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.bolt_rounded,
                        color: RestoreColors.primary,
                        size: 20,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Live Mission Feed',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ...events
                      .take(6)
                      .map(
                        (event) => Padding(
                          padding: const EdgeInsets.only(bottom: 7),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 5),
                                child: Icon(
                                  Icons.circle,
                                  size: 6,
                                  color: RestoreColors.primary,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  event,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: RestoreColors.textSecondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _MiniBadge extends StatelessWidget {
  const _MiniBadge({
    required this.label,
    required this.color,
    required this.bg,
  });

  final String label;
  final Color color;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
