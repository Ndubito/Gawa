import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import '../theme/tokens.dart';
import 'avatar.dart';
import 'gawa_icon.dart';

/// `.topbar` (mobile): 64px tall, sticky, blurred translucent surface, a brand
/// mark on the left and bell / theme-toggle / avatar on the right.
class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ThemeScope.of(context);
    final c = controller.colors;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: c.surface.withValues(alpha: 0.82),
            border: Border(bottom: BorderSide(color: c.line)),
          ),
          child: Row(
            children: [
              const _BrandMark(),
              const SizedBox(width: 10),
              Text(
                'gawa',
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  letterSpacing: emSpacing(-0.06, 21),
                  color: c.ink,
                ),
              ),
              const Spacer(),
              _CircleButton(
                onTap: () {},
                color: c,
                badge: '3',
                child: GawaIcon(GawaIconName.bell, size: 20, color: c.ink),
              ),
              const SizedBox(width: 6),
              _CircleButton(
                onTap: controller.toggle,
                color: c,
                child: GawaIcon(
                  controller.dark ? GawaIconName.sun : GawaIconName.moon,
                  size: 20,
                  color: c.ink,
                ),
              ),
              const SizedBox(width: 6),
              const Avatar(name: 'MN', tone: 2, size: 36),
            ],
          ),
        ),
      ),
    );
  }
}

/// `.brandmark` — three rotated blue bars.
class _BrandMark extends StatelessWidget {
  const _BrandMark();

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    Widget bar(double height) => Container(
          width: 7,
          height: height,
          decoration: BoxDecoration(
            color: c.blue,
            borderRadius: BorderRadius.circular(5),
          ),
        );
    return SizedBox(
      width: 30,
      height: 30,
      child: Center(
        child: Transform.rotate(
          angle: -22 * math.pi / 180,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              bar(22),
              const SizedBox(width: 2),
              bar(28),
              const SizedBox(width: 2),
              bar(16),
            ],
          ),
        ),
      ),
    );
  }
}

/// `.icon-btn` / `.theme-btn` — 36px circle (mobile) with optional coral badge.
class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.child,
    required this.onTap,
    required this.color,
    this.badge,
  });

  final Widget child;
  final VoidCallback onTap;
  final GawaColors color;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final button = Material(
      color: color.surface,
      shape: CircleBorder(side: BorderSide(color: color.line)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(width: 36, height: 36, child: Center(child: child)),
      ),
    );
    if (badge == null) return button;
    return SizedBox(
      width: 36,
      height: 36,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          button,
          Positioned(
            right: -2,
            top: -3,
            child: Container(
              width: 18,
              height: 18,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: color.coral,
                shape: BoxShape.circle,
                border: Border.all(color: color.surface, width: 2),
              ),
              child: Text(
                badge!,
                style: const TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
