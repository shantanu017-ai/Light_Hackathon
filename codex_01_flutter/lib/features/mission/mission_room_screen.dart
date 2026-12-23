import 'package:codex_01_client/codex_01_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/category_style.dart';
import '../../core/restore_theme.dart';
import '../../providers/mission_providers.dart';
import '../../widgets/animated_restore_logo.dart';
import '../../widgets/impact_dashboard.dart';
import '../../widgets/mission_dialogs.dart';
import '../../widgets/task_card.dart';

/// Live mission room with real-time Serverpod stream sync, zone search,
/// category filters, responsive 2-pane web layout, and tabbed mobile layout.
class MissionRoomScreen extends ConsumerStatefulWidget {
  const MissionRoomScreen({super.key, required this.session});

  final ActiveSession session;

  @override
  ConsumerState<MissionRoomScreen> createState() => _MissionRoomScreenState();
}

class _MissionRoomScreenState extends ConsumerState<MissionRoomScreen> {
  int _mobileTabIndex = 0;
  bool _isMutating = false;
  TaskCategory? _selectedCategory;
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _runAction(Future<void> Function() action) async {
    setState(() => _isMutating = true);
    try {
      await action();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: RestoreColors.danger,
          content: Text(friendlyError(error)),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isMutating = false);
      }
    }
  }

  List<ConservationTask> _filterTasks(
    List<ConservationTask> tasks,
    TaskFilter filter,
  ) {
    final myName = widget.session.nickname.trim().toLowerCase();
    final query = _searchController.text.trim().toLowerCase();

    return tasks.where((t) {
      final matchesStatus = switch (filter) {
        TaskFilter.all => true,
        TaskFilter.open => t.status == TaskStatus.open,
        TaskFilter.mine =>
          t.claimedByNickname?.trim().toLowerCase() == myName ||
              t.completedByNickname?.trim().toLowerCase() == myName,
        TaskFilter.completed => t.status == TaskStatus.completed,
      };
      if (!matchesStatus) return false;
      if (_selectedCategory != null && t.category != _selectedCategory) {
        return false;
      }
      if (query.isNotEmpty) {
        return t.title.toLowerCase().contains(query) ||
            t.zoneName.toLowerCase().contains(query) ||
            t.description.toLowerCase().contains(query);
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final joinCode = widget.session.joinCode;
    final asyncSnapshot = ref.watch(roomStreamProvider(joinCode));
    final snapshot =
        asyncSnapshot.asData?.value ?? widget.session.initialSnapshot;

    if (snapshot == null && asyncSnapshot.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (snapshot == null && asyncSnapshot.hasError) {
      return Scaffold(
        appBar: AppBar(title: const Text('RestoreCrew')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.cloud_off_rounded,
                  size: 48,
                  color: RestoreColors.danger,
                ),
                const SizedBox(height: 12),
                Text(
                  friendlyError(asyncSnapshot.error!),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 15),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    OutlinedButton(
                      onPressed: () => ref
                          .read(activeSessionProvider.notifier)
                          .leaveSession(),
                      child: const Text('Back Home'),
                    ),
                    const SizedBox(width: 10),
                    FilledButton(
                      onPressed: () =>
                          ref.invalidate(roomStreamProvider(joinCode)),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }

    final current = snapshot!;
    final room = current.room;
    final isHost = widget.session.isHost;
    final isWide = MediaQuery.sizeOf(context).width >= 960;
    final activeFilter = ref.watch(taskFilterProvider);
    final filteredTasks = _filterTasks(current.tasks, activeFilter);

    return Scaffold(
      appBar: _buildAppBar(room, isHost, isWide),
      floatingActionButton:
          isHost &&
              room.status != MissionStatus.ended &&
              (_mobileTabIndex == 0 || isWide)
          ? FloatingActionButton.extended(
              onPressed: _isMutating ? null : () => _handleAddTask(room),
              backgroundColor: RestoreColors.primary,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add Zone Task'),
            )
          : null,
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: _mobileTabIndex,
              backgroundColor: RestoreColors.surface,
              indicatorColor: RestoreColors.primarySoft,
              onDestinationSelected: (index) =>
                  setState(() => _mobileTabIndex = index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.checklist_rounded),
                  label: 'Zones & Tasks',
                ),
                NavigationDestination(
                  icon: Icon(Icons.eco_outlined),
                  label: 'Impact & Crew',
                ),
              ],
            ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Column(
            children: [
              if (current.lastActivity != null &&
                  current.lastActivity!.trim().isNotEmpty)
                _ActivityBanner(
                  message: current.lastActivity!,
                  isStreamConnected: asyncSnapshot.hasValue,
                ),
              Expanded(
                child: isWide
                    ? Padding(
                        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 7,
                              child: _buildTasksPane(
                                current,
                                filteredTasks,
                                activeFilter,
                                isHost,
                              ),
                            ),
                            const SizedBox(width: 22),
                            Expanded(
                              flex: 4,
                              child: SingleChildScrollView(
                                child: ImpactDashboard(
                                  snapshot: current,
                                  currentNickname: widget.session.nickname,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : _mobileTabIndex == 0
                    ? Padding(
                        padding: const EdgeInsets.fromLTRB(14, 10, 14, 80),
                        child: _buildTasksPane(
                          current,
                          filteredTasks,
                          activeFilter,
                          isHost,
                        ),
                      )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
                        child: ImpactDashboard(
                          snapshot: current,
                          currentNickname: widget.session.nickname,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    MissionRoom room,
    bool isHost,
    bool isWide,
  ) {
    final (statusText, statusColor, statusBg) = switch (room.status) {
      MissionStatus.waiting => (
        'Waiting',
        RestoreColors.amber,
        RestoreColors.amberSoft,
      ),
      MissionStatus.live => (
        'Live Blitz',
        RestoreColors.primary,
        RestoreColors.primarySoft,
      ),
      MissionStatus.ended => (
        'Ended',
        RestoreColors.textSecondary,
        RestoreColors.surfaceMuted,
      ),
    };

    return AppBar(
      toolbarHeight: 68,
      shape: const Border(bottom: BorderSide(color: RestoreColors.border)),
      leading: IconButton(
        tooltip: 'Back to Missions Hub',
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () =>
            ref.read(activeSessionProvider.notifier).leaveSession(),
      ),
      titleSpacing: 4,
      title: Row(
        children: [
          const AnimatedRestoreLogo(size: 32),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        room.title,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (isWide) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: statusBg,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          statusText,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: statusColor,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                Text(
                  isWide
                      ? '${room.locationName} · Signed in as ${widget.session.nickname}'
                      : '$statusText · ${room.locationName}',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isWide ? FontWeight.w400 : FontWeight.w600,
                    color: isWide ? RestoreColors.textSecondary : statusColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: OutlinedButton.icon(
            style: isWide
                ? null
                : OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                  ),
            onPressed: () => showShareRoomDialog(context, room: room),
            icon: const Icon(Icons.qr_code_2_rounded, size: 18),
            label: Text(isWide ? 'Code: ${room.joinCode}' : room.joinCode),
          ),
        ),
        if (isHost && room.status == MissionStatus.waiting) ...[
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: FilledButton.icon(
              onPressed: _isMutating
                  ? null
                  : () => _runAction(
                      () => ref
                          .read(missionActionsProvider)
                          .startMission(
                            joinCode: room.joinCode,
                            actorNickname: widget.session.nickname,
                          ),
                    ),
              icon: const Icon(Icons.play_arrow_rounded, size: 19),
              label: Text(isWide ? 'Start Blitz' : 'Start'),
            ),
          ),
        ],
        if (isHost && room.status == MissionStatus.live) ...[
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: RestoreColors.coral,
                side: BorderSide(
                  color: RestoreColors.coral.withValues(alpha: 0.4),
                ),
              ),
              onPressed: _isMutating
                  ? null
                  : () => _runAction(
                      () => ref
                          .read(missionActionsProvider)
                          .endMission(
                            joinCode: room.joinCode,
                            actorNickname: widget.session.nickname,
                          ),
                    ),
              child: Text(isWide ? 'End Mission' : 'End'),
            ),
          ),
        ],
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildTasksPane(
    RoomSnapshot snapshot,
    List<ConservationTask> filteredTasks,
    TaskFilter activeFilter,
    bool isHost,
  ) {
    final room = snapshot.room;
    final completedCount = snapshot.tasks
        .where((t) => t.status == TaskStatus.completed)
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (room.status == MissionStatus.waiting)
          _StatusCallout(
            icon: Icons.hourglass_top_rounded,
            color: RestoreColors.amber,
            bg: RestoreColors.amberSoft,
            title: isHost
                ? 'Crew is gathering (${snapshot.participants.length} joined)'
                : 'Waiting for ${room.hostNickname} to start the blitz',
            subtitle: isHost
                ? 'Tap "Start Blitz" above when ready, or share code ${room.joinCode}.'
                : 'Review the conservation zones below—claiming unlocks as soon as the host starts.',
          )
        else if (room.status == MissionStatus.ended)
          _StatusCallout(
            icon: Icons.celebration_rounded,
            color: RestoreColors.primaryDark,
            bg: RestoreColors.primarySoft,
            title:
                'Mission Complete! $completedCount of ${snapshot.tasks.length} zones restored',
            subtitle:
                'Thank you to all ${snapshot.participants.length} crew members for protecting ${room.locationName}.',
          ),
        if (room.status != MissionStatus.live) const SizedBox(height: 12),
        TextField(
          controller: _searchController,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: 'Search zones or tasks...',
            prefixIcon: const Icon(Icons.search_rounded, size: 20),
            isDense: true,
            suffixIcon: _searchController.text.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.clear_rounded, size: 18),
                    onPressed: () {
                      _searchController.clear();
                      setState(() {});
                    },
                  ),
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _FilterChipItem(
                label: 'All (${snapshot.tasks.length})',
                selected: activeFilter == TaskFilter.all,
                onTap: () => ref
                    .read(taskFilterProvider.notifier)
                    .setFilter(TaskFilter.all),
              ),
              const SizedBox(width: 8),
              _FilterChipItem(
                label: 'Open',
                selected: activeFilter == TaskFilter.open,
                onTap: () => ref
                    .read(taskFilterProvider.notifier)
                    .setFilter(TaskFilter.open),
              ),
              const SizedBox(width: 8),
              _FilterChipItem(
                label: 'My Tasks',
                selected: activeFilter == TaskFilter.mine,
                onTap: () => ref
                    .read(taskFilterProvider.notifier)
                    .setFilter(TaskFilter.mine),
              ),
              const SizedBox(width: 8),
              _FilterChipItem(
                label: 'Restored',
                selected: activeFilter == TaskFilter.completed,
                onTap: () => ref
                    .read(taskFilterProvider.notifier)
                    .setFilter(TaskFilter.completed),
              ),
              const SizedBox(width: 12),
              ...TaskCategory.values.map((cat) {
                final style = CategoryStyle.of(cat);
                final selected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(style.shortLabel),
                    avatar: Icon(style.icon, size: 15, color: style.color),
                    selected: selected,
                    showCheckmark: false,
                    onSelected: (_) => setState(() {
                      _selectedCategory = selected ? null : cat;
                    }),
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: filteredTasks.isEmpty
              ? const Center(
                  child: Text(
                    'No conservation tasks match this filter.',
                    style: TextStyle(color: RestoreColors.textSecondary),
                  ),
                )
              : ListView.separated(
                  itemCount: filteredTasks.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final task = filteredTasks[index];
                    return TaskCard(
                      task: task,
                      missionStatus: room.status,
                      currentNickname: widget.session.nickname,
                      isHost: isHost,
                      isBusy: _isMutating,
                      onClaim: () => _runAction(
                        () => ref
                            .read(missionActionsProvider)
                            .claimTask(
                              joinCode: room.joinCode,
                              taskId: task.id!,
                              nickname: widget.session.nickname,
                            ),
                      ),
                      onRelease: () => _runAction(
                        () => ref
                            .read(missionActionsProvider)
                            .releaseTask(
                              joinCode: room.joinCode,
                              taskId: task.id!,
                              nickname: widget.session.nickname,
                            ),
                      ),
                      onComplete: () => _handleCompleteTask(room, task),
                      onDelete: () => _runAction(
                        () => ref
                            .read(missionActionsProvider)
                            .deleteTask(
                              joinCode: room.joinCode,
                              taskId: task.id!,
                              actorNickname: widget.session.nickname,
                            ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Future<void> _handleCompleteTask(
    MissionRoom room,
    ConservationTask task,
  ) async {
    final result = await showCompleteTaskDialog(context, task: task);
    if (result == null || !mounted) return;
    await _runAction(
      () => ref
          .read(missionActionsProvider)
          .completeTask(
            joinCode: room.joinCode,
            taskId: task.id!,
            nickname: widget.session.nickname,
            impactAmount: result.impactAmount,
            completionNote: result.note,
          ),
    );
  }

  Future<void> _handleAddTask(MissionRoom room) async {
    final draft = await showAddTaskDialog(context);
    if (draft == null || !mounted) return;
    await _runAction(
      () => ref
          .read(missionActionsProvider)
          .addTask(
            joinCode: room.joinCode,
            actorNickname: widget.session.nickname,
            zoneName: draft.zoneName,
            title: draft.title,
            description: draft.description,
            category: draft.category,
            targetCount: draft.targetCount,
            unit: draft.unit,
          ),
    );
  }
}

class _ActivityBanner extends StatelessWidget {
  const _ActivityBanner({
    required this.message,
    required this.isStreamConnected,
  });

  final String message;
  final bool isStreamConnected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: const BoxDecoration(
        color: RestoreColors.primarySoft,
        border: Border(bottom: BorderSide(color: RestoreColors.border)),
      ),
      child: Row(
        children: [
          Icon(
            isStreamConnected ? Icons.bolt_rounded : Icons.sync_rounded,
            size: 17,
            color: RestoreColors.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: RestoreColors.primaryDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusCallout extends StatelessWidget {
  const _StatusCallout({
    required this.icon,
    required this.color,
    required this.bg,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color color;
  final Color bg;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: color,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: RestoreColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  const _FilterChipItem({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      labelStyle: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 13,
        color: selected
            ? RestoreColors.primaryDark
            : RestoreColors.textSecondary,
      ),
      showCheckmark: false,
    );
  }
}
