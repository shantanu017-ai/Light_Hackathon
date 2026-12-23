// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/category_style.dart';
import '../../core/restore_theme.dart';
import '../../providers/mission_providers.dart';
import '../../widgets/animated_restore_logo.dart';
import '../../widgets/server_settings_dialog.dart';

/// Step 1 of RestoreCrew: Register a new conservation account, then log in to
/// enter the main application (works online via Serverpod or offline on device).
class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  static const _roles = [
    'Volunteer',
    'Tree Steward',
    'Park Coordinator',
    'Botany Guide',
  ];

  bool _isRegisterTab = false;
  bool _isSubmitting = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _showNetworkActions = false;
  String _selectedRole = _roles.first;
  String? _errorText;
  String? _successText;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _isSubmitting = true;
      _errorText = null;
      _successText = null;
      _showNetworkActions = false;
    });

    try {
      final actions = ref.read(missionActionsProvider);
      if (_isRegisterTab) {
        final password = _passwordController.text;
        if (password != _confirmController.text) {
          setState(() {
            _isSubmitting = false;
            _errorText = 'Passwords do not match.';
          });
          return;
        }
        final profile = await actions.register(
          fullName: _nameController.text,
          email: _emailController.text,
          password: password,
          bioRole: _selectedRole,
        );
        if (!mounted) return;
        setState(() {
          _isRegisterTab = false;
          _passwordController.clear();
          _confirmController.clear();
          _emailController.text = profile.email;
          _successText =
              'Registered ${profile.fullName} (${profile.email})! '
              'Please log in to start RestoreCrew.';
        });
      } else {
        await actions.login(
          email: _emailController.text,
          password: _passwordController.text,
        );
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorText = friendlyError(error);
        _showNetworkActions = isNetworkConnectionError(error);
      });
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Future<void> _switchToOffline() async {
    await ref.read(offlineModeProvider.notifier).setOffline(true);
    if (!mounted) return;
    setState(() {
      _errorText = null;
      _showNetworkActions = false;
      _successText =
          'Offline Mode enabled! Register or log in directly on this device.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 880;
    final serverHealth = ref.watch(serverHealthProvider);
    final isOffline = ref.watch(offlineModeProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF3FAF5),
              Color(0xFFFAFDFB),
              Color(0xFFEEF7F6),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 32 : 18,
                vertical: isWide ? 32 : 20,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1080),
                child: isWide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 6,
                            child: _AuthHero(
                              isWide: true,
                              isOffline: isOffline,
                              serverHealth: serverHealth,
                              onOpenSettings: () =>
                                  showServerSettingsDialog(context, ref),
                            ),
                          ),
                          const SizedBox(width: 40),
                          Expanded(
                            flex: 5,
                            child: _buildAuthCard(isOffline),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _AuthHero(
                            isWide: false,
                            isOffline: isOffline,
                            serverHealth: serverHealth,
                            onOpenSettings: () =>
                                showServerSettingsDialog(context, ref),
                          ),
                          const SizedBox(height: 22),
                          _buildAuthCard(isOffline),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAuthCard(bool isOffline) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: RestoreColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: RestoreColors.surfaceMuted,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _AuthTabButton(
                      label: 'Log In',
                      icon: Icons.login_rounded,
                      selected: !_isRegisterTab,
                      onTap: () => setState(() {
                        _isRegisterTab = false;
                        _errorText = null;
                        _showNetworkActions = false;
                      }),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: _AuthTabButton(
                      label: 'Register',
                      icon: Icons.person_add_alt_1_rounded,
                      selected: _isRegisterTab,
                      onTap: () => setState(() {
                        _isRegisterTab = true;
                        _errorText = null;
                        _successText = null;
                        _showNetworkActions = false;
                      }),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            if (_successText != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: RestoreColors.primarySoft,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: RestoreColors.primary.withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      color: RestoreColors.primary,
                      size: 19,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _successText!,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: RestoreColors.primaryDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
            ],
            if (_isRegisterTab) ...[
              TextField(
                controller: _nameController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  hintText: 'e.g. Maya Rao',
                  prefixIcon: Icon(Icons.badge_outlined),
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
                      (role) => DropdownMenuItem(
                        value: role,
                        child: Text(role),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _selectedRole = value);
                },
              ),
              const SizedBox(height: 12),
            ],
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Email Address',
                hintText: 'maya@example.com',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              textInputAction: _isRegisterTab
                  ? TextInputAction.next
                  : TextInputAction.done,
              onSubmitted: (_) {
                if (!_isRegisterTab && !_isSubmitting) _submit();
              },
              decoration: InputDecoration(
                labelText: 'Password',
                hintText: _isRegisterTab ? 'At least 6 characters' : '',
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                suffixIcon: IconButton(
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
            ),
            if (_isRegisterTab) ...[
              const SizedBox(height: 12),
              TextField(
                controller: _confirmController,
                obscureText: _obscureConfirm,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _isSubmitting ? null : _submit(),
                decoration: InputDecoration(
                  labelText: 'Confirm Password',
                  prefixIcon: const Icon(Icons.lock_reset_rounded),
                  suffixIcon: IconButton(
                    onPressed: () =>
                        setState(() => _obscureConfirm = !_obscureConfirm),
                    icon: Icon(
                      _obscureConfirm
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  ),
                ),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.error_outline_rounded,
                          color: RestoreColors.danger,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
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
                    ),
                    if (_showNetworkActions) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FilledButton.tonalIcon(
                            onPressed: _switchToOffline,
                            icon: const Icon(
                              Icons.offline_bolt_outlined,
                              size: 17,
                            ),
                            label: const Text('Use Offline on Device'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () =>
                                showServerSettingsDialog(context, ref),
                            icon: const Icon(Icons.dns_outlined, size: 17),
                            label: const Text('Set Server URL'),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _isSubmitting ? null : _submit,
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
                      _isRegisterTab
                          ? Icons.how_to_reg_rounded
                          : Icons.arrow_forward_rounded,
                      size: 19,
                    ),
              label: Text(
                _isSubmitting
                    ? (_isRegisterTab ? 'Creating account...' : 'Logging in...')
                    : (_isRegisterTab
                          ? 'Register Account'
                          : 'Log In & Start App'),
              ),
            ),
            const SizedBox(height: 10),
            if (!isOffline)
              TextButton.icon(
                onPressed: _switchToOffline,
                icon: const Icon(Icons.offline_bolt_outlined, size: 17),
                label: const Text('No server? Work Offline on This Device'),
              )
            else
              TextButton.icon(
                onPressed: () => showServerSettingsDialog(context, ref),
                icon: const Icon(Icons.cloud_outlined, size: 17),
                label: const Text('Offline Mode Active · Switch to Server'),
              ),
          ],
        ),
      ),
    );
  }
}

class _AuthHero extends StatelessWidget {
  const _AuthHero({
    required this.isWide,
    required this.isOffline,
    required this.serverHealth,
    required this.onOpenSettings,
  });

  final bool isWide;
  final bool isOffline;
  final AsyncValue<bool> serverHealth;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final isOnline = serverHealth.asData?.value ?? false;
    final isChecking = serverHealth.isLoading;

    final (badgeIcon, badgeLabel, badgeBg, badgeColor) = isOffline
        ? (
            Icons.offline_bolt_rounded,
            'Offline Mode · On-Device',
            RestoreColors.secondarySoft,
            RestoreColors.secondary,
          )
        : isChecking
        ? (
            Icons.sync_rounded,
            'Checking server...',
            RestoreColors.surfaceMuted,
            RestoreColors.textSecondary,
          )
        : isOnline
        ? (
            Icons.check_circle_rounded,
            'Server Connected',
            RestoreColors.primarySoft,
            RestoreColors.primaryDark,
          )
        : (
            Icons.settings_ethernet_rounded,
            'Server Offline · Tap Settings',
            RestoreColors.amberSoft,
            RestoreColors.amber,
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const AnimatedRestoreLogo(size: 38, showLiveBadge: true),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: RestoreColors.primarySoft,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: RestoreColors.primary.withValues(alpha: 0.2),
                ),
              ),
              child: const Text(
                'RestoreCrew · Live Conservation Blitz',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: RestoreColors.primaryDark,
                ),
              ),
            ),
            InkWell(
              onTap: onOpenSettings,
              borderRadius: BorderRadius.circular(999),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: RestoreColors.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(badgeIcon, size: 15, color: badgeColor),
                    const SizedBox(width: 6),
                    Text(
                      badgeLabel,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: badgeColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: isWide ? 20 : 14),
        Text(
          'Preserve & restore local nature, together in real time.',
          style: TextStyle(
            fontSize: isWide ? 38 : 27,
            height: 1.15,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.6,
            color: RestoreColors.textPrimary,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'RestoreCrew connects community volunteers, park stewards, and '
          'campus teams to water saplings, clear plastic, manage invasive '
          'species, and document sustainable native flora—online or offline.',
          style: TextStyle(
            fontSize: isWide ? 16 : 14.5,
            height: 1.5,
            color: RestoreColors.textSecondary,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: RestoreColors.border),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'How to get started',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: RestoreColors.textPrimary,
                ),
              ),
              SizedBox(height: 10),
              _StepRow(
                step: '1',
                text: 'Register your volunteer or coordinator account.',
              ),
              SizedBox(height: 8),
              _StepRow(
                step: '2',
                text: 'Log in online (or use Offline Mode on any phone).',
              ),
              SizedBox(height: 8),
              _StepRow(
                step: '3',
                text:
                    'Create a conservation room or join a live park blitz in 1 tap.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.step, required this.text});

  final String step;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 22,
          height: 22,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: RestoreColors.primarySoft,
            shape: BoxShape.circle,
          ),
          child: Text(
            step,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: RestoreColors.primaryDark,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13.5,
              color: RestoreColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}

class _AuthTabButton extends StatelessWidget {
  const _AuthTabButton({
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(11),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 17,
              color: selected
                  ? RestoreColors.primary
                  : RestoreColors.textSecondary,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: selected
                      ? RestoreColors.textPrimary
                      : RestoreColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
