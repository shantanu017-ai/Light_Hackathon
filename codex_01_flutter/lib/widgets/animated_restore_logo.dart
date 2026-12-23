// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/restore_theme.dart';

/// Live animated RestoreCrew brand mark with a pulsing signal ring, swaying
/// leaf emblem, and live status dot to show the app is actively running.
class AnimatedRestoreLogo extends StatefulWidget {
  const AnimatedRestoreLogo({
    super.key,
    this.size = 40,
    this.showLiveBadge = false,
  });

  final double size;
  final bool showLiveBadge;

  @override
  State<AnimatedRestoreLogo> createState() => _AnimatedRestoreLogoState();
}

class _AnimatedRestoreLogoState extends State<AnimatedRestoreLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        // Smooth wave 0 -> 1 -> 0 for leaf sway and live dot pulse.
        final wave = (t < 0.5 ? t * 2 : (1 - t) * 2);
        final pulseScale = 0.85 + (t * 0.45);
        final pulseOpacity = (1.0 - t).clamp(0.0, 1.0) * 0.42;
        final leafTilt = (wave - 0.5) * 0.14;
        final dotScale = 0.88 + (wave * 0.28);

        final badge = SizedBox(
          width: widget.size + 8,
          height: widget.size + 8,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Transform.scale(
                scale: pulseScale,
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: RestoreColors.primary.withValues(
                        alpha: pulseOpacity,
                      ),
                      width: 2.2,
                    ),
                  ),
                ),
              ),
              Container(
                width: widget.size,
                height: widget.size,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFE5F6EC), Color(0xFFD5F0E3)],
                  ),
                  borderRadius: BorderRadius.circular(widget.size * 0.32),
                  border: Border.all(
                    color: RestoreColors.primary.withValues(alpha: 0.22),
                  ),
                ),
                child: Transform.rotate(
                  angle: leafTilt,
                  child: Icon(
                    Icons.spa_rounded,
                    color: RestoreColors.primary,
                    size: widget.size * 0.55,
                  ),
                ),
              ),
              Positioned(
                top: 2,
                right: 2,
                child: Transform.scale(
                  scale: dotScale,
                  child: Container(
                    width: widget.size * 0.26,
                    height: widget.size * 0.26,
                    decoration: BoxDecoration(
                      color: const Color(0xFF16A34A),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );

        if (!widget.showLiveBadge) return badge;

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            badge,
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: RestoreColors.primarySoft,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: RestoreColors.primary.withValues(alpha: 0.22),
                ),
              ),
              child: const Text(
                'LIVE',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                  color: RestoreColors.primaryDark,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
