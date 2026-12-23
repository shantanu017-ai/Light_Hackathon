import 'package:codex_01_client/codex_01_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/category_style.dart';
import '../../core/restore_theme.dart';
import '../../providers/mission_providers.dart';
import '../../widgets/animated_restore_logo.dart';
import '../../widgets/server_settings_dialog.dart';

/// Authenticated main hub with Missions Directory, project tagline + hero
/// illustration, illustrated Nature Guide with quick-launch actions, and
/// User Profile + Cumulative Impact.
class MainHubScreen extends ConsumerStatefulWidget {
  const MainHubScreen({super.key});

  @override
  ConsumerState<MainHubScreen> createState() => _MainHubScreenState();
}

class _MainHubScreenState extends ConsumerState<MainHubScreen> {
  int _selectedTab = 0;
  bool _isHostMode = false;
  bool _isSubmitting = false;
  String? _errorText;

  final _joinCodeController = TextEditingController();
  final _titleController = TextEditingController(
    text: 'Cubbon Park Sapling & Cleanup Blitz',
  );
  final _locationController = TextEditingController(
    text: 'North Grove & Lakeside Trail',
  );

  @override
  void dispose() {
    _joinCodeController.dispose();
    _titleController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _enterWithCode(String code) async {
    setState(() {
      _isSubmitting = true;
      _errorText = null;
    });
    try {
      await ref.read(missionActionsProvider).joinRoom(joinCode: code);
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorText = friendlyError(error));
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _createMission() async {
    setState(() {
      _isSubmitting = true;
      _errorText = null;
    });
    try {
      await ref
          .read(missionActionsProvider)
          .createRoom(
            title: _titleController.text,
            locationName: _locationController.text,
          );
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorText = friendlyError(error));
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _launchPresetFromGuide({
    required String missionTitle,
    required String locationName,
  }) {
    setState(() {
      _titleController.text = missionTitle;
      _locationController.text = locationName;
      _isHostMode = true;
      _selectedTab = 0;
      _errorText = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 920;
    final profileAsync = ref.watch(myProfileProvider);
    final profile = profileAsync.asData?.value;
    final isOffline = ref.watch(offlineModeProvider);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        shape: const Border(bottom: BorderSide(color: RestoreColors.border)),
        title: Row(
          children: [
            AnimatedRestoreLogo(size: 36, showLiveBadge: isWide),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'RestoreCrew',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                  ),
                  Text(
                    profile == null
                        ? 'Live Nature Conservation Workspace'
                        : '${profile.fullName} · ${profile.bioRole}',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: RestoreColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          if (isWide) ...[
            _TopNavChip(
              label: 'Missions',
              icon: Icons.explore_outlined,
              selected: _selectedTab == 0,
              onTap: () => setState(() => _selectedTab = 0),
            ),
            const SizedBox(width: 8),
            _TopNavChip(
              label: 'Nature Guide & Info',
              icon: Icons.menu_book_outlined,
              selected: _selectedTab == 1,
              onTap: () => setState(() => _selectedTab = 1),
            ),
            const SizedBox(width: 8),
            _TopNavChip(
              label: 'My Profile',
              icon: Icons.person_outline_rounded,
              selected: _selectedTab == 2,
              onTap: () => setState(() => _selectedTab = 2),
            ),
            const SizedBox(width: 12),
          ],
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: OutlinedButton.icon(
              style: isWide
                  ? null
                  : OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                    ),
              onPressed: () => showServerSettingsDialog(context, ref),
              icon: Icon(
                isOffline
                    ? Icons.offline_bolt_rounded
                    : Icons.cloud_done_outlined,
                size: 17,
                color: isOffline
                    ? RestoreColors.secondary
                    : RestoreColors.primary,
              ),
              label: Text(isOffline ? 'Offline' : 'Online'),
            ),
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: OutlinedButton.icon(
              style: isWide
                  ? null
                  : OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                    ),
              onPressed: () => ref.read(missionActionsProvider).logout(),
              icon: const Icon(Icons.logout_rounded, size: 17),
              label: Text(isWide ? 'Sign Out' : 'Exit'),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: _selectedTab,
              backgroundColor: RestoreColors.surface,
              indicatorColor: RestoreColors.primarySoft,
              onDestinationSelected: (i) => setState(() => _selectedTab = i),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  label: 'Missions',
                ),
                NavigationDestination(
                  icon: Icon(Icons.menu_book_outlined),
                  label: 'Nature Guide',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline_rounded),
                  label: 'Profile',
                ),
              ],
            ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: switch (_selectedTab) {
            0 => _buildMissionsTab(isWide, profile),
            1 => _AboutAndGuideView(
              onLaunchPreset: _launchPresetFromGuide,
            ),
            _ => _ProfileImpactView(profileAsync: profileAsync),
          },
        ),
      ),
    );
  }

  Widget _buildMissionsTab(bool isWide, CrewProfile? profile) {
    final missionsAsync = ref.watch(activeMissionsProvider);

    final heroBanner = _ProjectOverviewBanner(
      isWide: isWide,
      onLearnMore: () => setState(() => _selectedTab = 1),
    );
    final launchCard = _buildHostJoinCard(profile);
    final directoryCard = _buildActiveMissionsCard(missionsAsync);

    return SingleChildScrollView(
      padding: EdgeInsets.all(isWide ? 24 : 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          heroBanner,
          SizedBox(height: isWide ? 22 : 16),
          if (isWide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: launchCard),
                const SizedBox(width: 22),
                Expanded(flex: 6, child: directoryCard),
              ],
            )
          else ...[
            launchCard,
            const SizedBox(height: 16),
            directoryCard,
          ],
        ],
      ),
    );
  }

  Widget _buildHostJoinCard(CrewProfile? profile) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              profile == null
                  ? 'Start or Join a Conservation Blitz'
                  : 'Welcome, ${profile.fullName}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Launch a new park/campus room or enter an existing 5-character mission code.',
              style: TextStyle(
                fontSize: 13.5,
                color: RestoreColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: RestoreColors.surfaceMuted,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _HubSwitchBtn(
                      label: 'Join by Code',
                      selected: !_isHostMode,
                      onTap: () => setState(() {
                        _isHostMode = false;
                        _errorText = null;
                      }),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: _HubSwitchBtn(
                      label: 'Host New Mission',
                      selected: _isHostMode,
                      onTap: () => setState(() {
                        _isHostMode = true;
                        _errorText = null;
                      }),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (!_isHostMode) ...[
              TextField(
                controller: _joinCodeController,
                textCapitalization: TextCapitalization.characters,
                onSubmitted: (_) => _isSubmitting
                    ? null
                    : _enterWithCode(_joinCodeController.text),
                decoration: const InputDecoration(
                  labelText: '5-Character Room Code',
                  hintText: 'Enter code or tap a live room →',
                  prefixIcon: Icon(Icons.qr_code_rounded),
                ),
              ),
            ] else ...[
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Mission Title',
                  prefixIcon: Icon(Icons.eco_outlined),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Park, Lake, or Campus Location',
                  prefixIcon: Icon(Icons.place_outlined),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ActionChip(
                    label: const Text('Campus Sapling Care'),
                    onPressed: () {
                      _titleController.text = 'Campus Sapling & Shade Care';
                      _locationController.text = 'University East Quad';
                    },
                  ),
                  ActionChip(
                    label: const Text('Lakeside Plastic Blitz'),
                    onPressed: () {
                      _titleController.text = 'Lakeside Cleanup & Swale Clear';
                      _locationController.text = 'Agara Lake Walking Loop';
                    },
                  ),
                ],
              ),
            ],
            if (_errorText != null) ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: RestoreColors.dangerSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _errorText!,
                  style: const TextStyle(
                    fontSize: 13,
                    color: RestoreColors.danger,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _isSubmitting
                  ? null
                  : () => _isHostMode
                        ? _createMission()
                        : _enterWithCode(_joinCodeController.text),
              icon: _isSubmitting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Icon(
                      _isHostMode
                          ? Icons.rocket_launch_rounded
                          : Icons.groups_rounded,
                      size: 19,
                    ),
              label: Text(
                _isSubmitting
                    ? 'Opening...'
                    : (_isHostMode ? 'Create Mission Room' : 'Join Mission'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveMissionsCard(
    AsyncValue<List<MissionSummary>> missionsAsync,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.public_rounded,
                  color: RestoreColors.secondary,
                  size: 21,
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Active & Recent Missions',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                ),
                IconButton(
                  tooltip: 'Refresh missions',
                  onPressed: () => ref.invalidate(activeMissionsProvider),
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ],
            ),
            const Text(
              'Tap any open mission below to join directly without typing a code.',
              style: TextStyle(
                fontSize: 13,
                color: RestoreColors.textSecondary,
              ),
            ),
            const SizedBox(height: 14),
            missionsAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(28),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, _) => Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  friendlyError(error),
                  style: const TextStyle(color: RestoreColors.danger),
                ),
              ),
              data: (missions) {
                if (missions.isEmpty) {
                  return Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: RestoreColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.park_outlined,
                          size: 36,
                          color: RestoreColors.primary,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'No conservation missions yet',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Use "Host New Mission" to launch the first park or campus blitz!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: RestoreColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return Column(
                  children: missions.map((summary) {
                    final room = summary.room;
                    final isEnded = room.status == MissionStatus.ended;
                    final (label, color, bg) = switch (room.status) {
                      MissionStatus.waiting => (
                        'Waiting',
                        RestoreColors.amber,
                        RestoreColors.amberSoft,
                      ),
                      MissionStatus.live => (
                        'Live',
                        RestoreColors.primary,
                        RestoreColors.primarySoft,
                      ),
                      MissionStatus.ended => (
                        'Ended',
                        RestoreColors.textSecondary,
                        RestoreColors.surfaceMuted,
                      ),
                    };

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: RestoreColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: RestoreColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  room.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: bg,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  label,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${room.locationName} · Host: ${room.hostNickname}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: RestoreColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 10,
                            runSpacing: 8,
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                'Code ${room.joinCode} · ${summary.participantCount} crew · '
                                '${summary.completedTaskCount}/${summary.totalTaskCount} zones',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: RestoreColors.textPrimary,
                                ),
                              ),
                              FilledButton.tonalIcon(
                                onPressed: isEnded || _isSubmitting
                                    ? null
                                    : () => _enterWithCode(room.joinCode),
                                icon: const Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 16,
                                ),
                                label: Text(isEnded ? 'Ended' : 'Join Now'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Top overview card on the Missions page with project tagline and illustration.
class _ProjectOverviewBanner extends StatelessWidget {
  const _ProjectOverviewBanner({
    required this.isWide,
    required this.onLearnMore,
  });

  final bool isWide;
  final VoidCallback onLearnMore;

  @override
  Widget build(BuildContext context) {
    final textBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
          decoration: BoxDecoration(
            color: RestoreColors.primarySoft,
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Text(
            'Coordinate. Restore. See Impact Live.',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: RestoreColors.primaryDark,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Your community hub for real-time nature preservation & sustainable care.',
          style: TextStyle(
            fontSize: isWide ? 24 : 20,
            height: 1.2,
            fontWeight: FontWeight.w800,
            color: RestoreColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Divide any park, lakeside, or campus into clear action zones—sapling watering, '
          'plastic cleanup, invasive clearing, and native herb care—so every volunteer '
          'claims a zone and watches shared nature impact grow live.',
          style: TextStyle(
            fontSize: 13.5,
            height: 1.5,
            color: RestoreColors.textSecondary,
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const _MiniTag(
              icon: Icons.bolt_rounded,
              label: 'Live Multi-Device Sync',
            ),
            const _MiniTag(
              icon: Icons.qr_code_2_rounded,
              label: '5-Char Room Invite',
            ),
            TextButton.icon(
              onPressed: onLearnMore,
              icon: const Icon(Icons.menu_book_outlined, size: 17),
              label: const Text('Explore Visual Field Guide →'),
            ),
          ],
        ),
      ],
    );

    final imageBlock = ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Image.asset(
        'assets/images/hero_restore.jpg',
        height: isWide ? 215 : 175,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          height: isWide ? 215 : 175,
          color: RestoreColors.primarySoft,
          child: const Center(
            child: Icon(
              Icons.park_rounded,
              size: 56,
              color: RestoreColors.primary,
            ),
          ),
        ),
      ),
    );

    return Card(
      color: const Color(0xFFFCFEFC),
      child: Padding(
        padding: EdgeInsets.all(isWide ? 22 : 16),
        child: isWide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 6, child: textBlock),
                  const SizedBox(width: 24),
                  Expanded(flex: 4, child: imageBlock),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  imageBlock,
                  const SizedBox(height: 16),
                  textBlock,
                ],
              ),
      ),
    );
  }
}

class _AboutAndGuideView extends StatefulWidget {
  const _AboutAndGuideView({required this.onLaunchPreset});

  final void Function({
    required String missionTitle,
    required String locationName,
  })
  onLaunchPreset;

  @override
  State<_AboutAndGuideView> createState() => _AboutAndGuideViewState();
}

class _AboutAndGuideViewState extends State<_AboutAndGuideView> {
  final Set<int> _checkedPractice = {};

  static const _guideItems = [
    _GuideSpec(
      category: TaskCategory.waterSaplings,
      imageAsset: 'assets/images/guide_saplings.jpg',
      whatExact:
          'Young trees fail mostly in their first dry season due to evaporation and root competition.',
      preserveTip:
          'Clear weeds 30 cm around the stem and lay dry leaf mulch before pouring water.',
      useTip:
          'Slow-pour 2–3L at sunrise or dusk so roots absorb moisture instead of surface runoff.',
      checklistLabel: 'Mulched root ring & watered slowly',
      presetTitle: 'Campus Sapling & Shade Care Blitz',
      presetLocation: 'North Sapling Grove & Walkways',
    ),
    _GuideSpec(
      category: TaskCategory.clearPlastic,
      imageAsset: 'assets/images/guide_cleanup.jpg',
      whatExact:
          'Bottles and wrappers wash into storm drains and choke natural rainwater swales.',
      preserveTip:
          'Clear plastic along lakeshores and bioswale inlets before rainwater carries it downstream.',
      useTip:
          'Separate clean PET bottles for recycling from organic leaf litter for park composting.',
      checklistLabel: 'Sorted recyclables & cleared drain inlet',
      presetTitle: 'Lakeside Plastic & Swale Restoration',
      presetLocation: 'Lakeside Loop & Rainwater Inlets',
    ),
    _GuideSpec(
      category: TaskCategory.removeInvasive,
      imageAsset: 'assets/images/guide_invasive.jpg',
      whatExact:
          'Fast-spreading weeds like Lantana and Parthenium crowd out native grass and pollinators.',
      preserveTip:
          'Trim and uproot invasive patches before they drop seeds so native wildflowers recover.',
      useTip:
          'Bag invasive seed heads separately—never mix them into garden compost piles.',
      checklistLabel: 'Cleared invasive roots & bagged seed heads',
      presetTitle: 'Meadow Invasive Clearing Blitz',
      presetLocation: 'Pollinator Meadow & Trail Edge',
    ),
    _GuideSpec(
      category: TaskCategory.mapNative,
      imageAsset: 'assets/images/guide_native.jpg',
      whatExact:
          'Healthy Neem, Tulsi, and native herbs sustain birds, bees, and community wellness.',
      preserveTip:
          'Never uproot wild medicinal patches—always leave at least 70% intact to regenerate.',
      useTip:
          'Document healthy clusters and harvest only mature leaves sustainably by hand.',
      checklistLabel: 'Logged native species & left 70%+ intact',
      presetTitle: 'Native Herb & Shade Flora Mapping',
      presetLocation: 'Botanical Trail & East Garden',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    return SingleChildScrollView(
      padding: EdgeInsets.all(isWide ? 24 : 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      AnimatedRestoreLogo(size: 32),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'About RestoreCrew · How Every Blitz Works',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'RestoreCrew coordinates real-world nature preservation and sustainable '
                    'resource care across multiple phones and browsers. Pick a focus below '
                    'to preview the exact field action or launch a live mission room immediately.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: RestoreColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: const [
                      _InfoBox(
                        title: '1. Gather & Sync',
                        body:
                            'Host opens a mission room and shares a 5-char code or QR.',
                      ),
                      _InfoBox(
                        title: '2. Claim Zones',
                        body:
                            'Volunteers claim open zones so two people never duplicate work.',
                      ),
                      _InfoBox(
                        title: '3. Log Impact & Notes',
                        body:
                            'Record saplings watered, kg cleared, and field observations.',
                      ),
                      _InfoBox(
                        title: '4. Live Collective Board',
                        body:
                            'Track category totals and crew leaderboard until wrap-up.',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Visual Field Guide · Preservation & Sustainable Use',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: RestoreColors.primarySoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '${_checkedPractice.length}/${_guideItems.length} practiced',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: RestoreColors.primaryDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (isWide) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildGuideCard(0)),
                const SizedBox(width: 16),
                Expanded(child: _buildGuideCard(1)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildGuideCard(2)),
                const SizedBox(width: 16),
                Expanded(child: _buildGuideCard(3)),
              ],
            ),
          ] else
            ...List.generate(_guideItems.length, (i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _buildGuideCard(i),
              );
            }),
        ],
      ),
    );
  }

  Widget _buildGuideCard(int index) {
    final spec = _guideItems[index];
    final style = CategoryStyle.of(spec.category);
    final checked = _checkedPractice.contains(index);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              Image.asset(
                spec.imageAsset,
                height: 185,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  height: 185,
                  color: style.softColor,
                  child: Center(
                    child: Icon(style.icon, size: 48, color: style.color),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.94),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: RestoreColors.border),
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
                          fontWeight: FontWeight.w800,
                          color: style.color,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  spec.whatExact,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: RestoreColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Preserve: ${spec.preserveTip}',
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: RestoreColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Sustainable Use: ${spec.useTip}',
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: RestoreColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => setState(() {
                    if (checked) {
                      _checkedPractice.remove(index);
                    } else {
                      _checkedPractice.add(index);
                    }
                  }),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: checked
                          ? RestoreColors.primarySoft
                          : RestoreColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: checked
                            ? RestoreColors.primary.withValues(alpha: 0.35)
                            : RestoreColors.border,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          checked
                              ? Icons.check_box_rounded
                              : Icons.check_box_outline_blank_rounded,
                          size: 19,
                          color: checked
                              ? RestoreColors.primary
                              : RestoreColors.textMuted,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            spec.checklistLabel,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: checked
                                  ? RestoreColors.primaryDark
                                  : RestoreColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => widget.onLaunchPreset(
                      missionTitle: spec.presetTitle,
                      locationName: spec.presetLocation,
                    ),
                    icon: const Icon(Icons.rocket_launch_outlined, size: 17),
                    label: Text('Host ${style.shortLabel} Mission'),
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

class _GuideSpec {
  const _GuideSpec({
    required this.category,
    required this.imageAsset,
    required this.whatExact,
    required this.preserveTip,
    required this.useTip,
    required this.checklistLabel,
    required this.presetTitle,
    required this.presetLocation,
  });

  final TaskCategory category;
  final String imageAsset;
  final String whatExact;
  final String preserveTip;
  final String useTip;
  final String checklistLabel;
  final String presetTitle;
  final String presetLocation;
}

class _ProfileImpactView extends ConsumerStatefulWidget {
  const _ProfileImpactView({required this.profileAsync});

  final AsyncValue<CrewProfile?> profileAsync;

  @override
  ConsumerState<_ProfileImpactView> createState() => _ProfileImpactViewState();
}

class _ProfileImpactViewState extends ConsumerState<_ProfileImpactView> {
  static const _roles = [
    'Volunteer',
    'Tree Steward',
    'Park Coordinator',
    'Botany Guide',
  ];

  final _nameController = TextEditingController();
  String _selectedRole = _roles.first;
  bool _initializedFromProfile = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.profileAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(friendlyError(err)),
        ),
      ),
      data: (profile) {
        if (profile == null) {
          return const Center(child: Text('Please sign in to view profile.'));
        }
        if (!_initializedFromProfile) {
          _nameController.text = profile.fullName;
          _selectedRole = _roles.contains(profile.bioRole)
              ? profile.bioRole
              : _roles.first;
          _initializedFromProfile = true;
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 26,
                                backgroundColor: RestoreColors.primarySoft,
                                child: Text(
                                  profile.fullName.trim().isEmpty
                                      ? 'R'
                                      : profile.fullName
                                            .trim()[0]
                                            .toUpperCase(),
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    color: RestoreColors.primaryDark,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      profile.fullName,
                                      style: const TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    Text(
                                      '${profile.email} · ${profile.bioRole}',
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        color: RestoreColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              Expanded(
                                child: _StatTile(
                                  label: 'Missions',
                                  value: '${profile.missionsJoined}',
                                  color: RestoreColors.secondary,
                                  bg: RestoreColors.secondarySoft,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _StatTile(
                                  label: 'Zones Done',
                                  value: '${profile.tasksCompleted}',
                                  color: RestoreColors.primary,
                                  bg: RestoreColors.primarySoft,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _StatTile(
                                  label: 'Impact Units',
                                  value: '${profile.totalImpact}',
                                  color: RestoreColors.amber,
                                  bg: RestoreColors.amberSoft,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'Edit Profile Details',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 14),
                          TextField(
                            controller: _nameController,
                            decoration: const InputDecoration(
                              labelText: 'Display Name',
                              prefixIcon: Icon(Icons.person_outline_rounded),
                            ),
                          ),
                          const SizedBox(height: 12),
                          DropdownButtonFormField<String>(
                            initialValue: _selectedRole,
                            decoration: const InputDecoration(
                              labelText: 'Conservation Role',
                              prefixIcon: Icon(Icons.eco_outlined),
                            ),
                            items: _roles
                                .map(
                                  (r) => DropdownMenuItem(
                                    value: r,
                                    child: Text(r),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) {
                              if (v != null) setState(() => _selectedRole = v);
                            },
                          ),
                          const SizedBox(height: 18),
                          FilledButton.icon(
                            onPressed: _isSaving
                                ? null
                                : () async {
                                    setState(() => _isSaving = true);
                                    try {
                                      await ref
                                          .read(missionActionsProvider)
                                          .updateProfile(
                                            fullName: _nameController.text,
                                            bioRole: _selectedRole,
                                          );
                                      if (!context.mounted) return;
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text('Profile updated!'),
                                        ),
                                      );
                                    } catch (e) {
                                      if (!context.mounted) return;
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          backgroundColor: RestoreColors.danger,
                                          content: Text(friendlyError(e)),
                                        ),
                                      );
                                    } finally {
                                      if (mounted) {
                                        setState(() => _isSaving = false);
                                      }
                                    }
                                  },
                            icon: const Icon(Icons.save_outlined, size: 18),
                            label: Text(
                              _isSaving ? 'Saving...' : 'Save Profile',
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
        );
      },
    );
  }
}

class _TopNavChip extends StatelessWidget {
  const _TopNavChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: selected
                ? RestoreColors.primaryDark
                : RestoreColors.textSecondary,
          ),
          const SizedBox(width: 6),
          Text(label),
        ],
      ),
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onTap(),
    );
  }
}

class _HubSwitchBtn extends StatelessWidget {
  const _HubSwitchBtn({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(11),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 13.5,
            color: selected
                ? RestoreColors.textPrimary
                : RestoreColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _MiniTag extends StatelessWidget {
  const _MiniTag({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: RestoreColors.surfaceMuted,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: RestoreColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: RestoreColors.primary),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: RestoreColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  const _InfoBox({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: RestoreColors.surfaceMuted,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: RestoreColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 14,
              color: RestoreColors.primaryDark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            body,
            style: const TextStyle(
              fontSize: 12.5,
              color: RestoreColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.color,
    required this.bg,
  });

  final String label;
  final String value;
  final Color color;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: RestoreColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
