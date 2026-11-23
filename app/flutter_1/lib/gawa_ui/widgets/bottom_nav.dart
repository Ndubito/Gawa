import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import 'gawa_icon.dart';

/// `.bottom-nav` (final mobile rules): full-width fixed bar, 76px tall, blurred
/// translucent surface, top border only, four tabs. Active tab = surface2 pill,
/// ink label, blue icon. Bills carries a coral "3" badge.
class BottomNav extends StatelessWidget {
  const BottomNav({
    super.key,
    required this.current,
    required this.onSelect,
    required this.onMore,
  });

  /// 'Home' | 'Bills' | 'Group'.
  final String current;
  final ValueChanged<String> onSelect;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    final safeBottom = MediaQuery.of(context).padding.bottom;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 76 + (safeBottom > 8 ? safeBottom - 8 : 0),
          padding: EdgeInsets.fromLTRB(14, 8, 14, safeBottom > 8 ? safeBottom : 8),
          decoration: BoxDecoration(
            color: c.surface.withValues(alpha: 0.88),
            border: Border(top: BorderSide(color: c.line)),
            boxShadow: c.shadow,
          ),
          child: Row(
            children: [
              _NavButton(
                label: 'Home',
                icon: GawaIconName.home,
                active: current == 'Home',
                onTap: () => onSelect('Home'),
              ),
              _NavButton(
                label: 'Bills',
                icon: GawaIconName.bill,
                active: current == 'Bills',
                badge: '3',
                onTap: () => onSelect('Bills'),
              ),
              _NavButton(
                label: 'Group',
                icon: GawaIconName.group,
                active: current == 'Group',
                onTap: () => onSelect('Group'),
              ),
              _NavButton(
                label: 'More',
                icon: GawaIconName.more,
                active: false,
                onTap: onMore,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.label,
    required this.icon,
    required this.active,
    required this.onTap,
    this.badge,
  });

  final String label;
  final GawaIconName icon;
  final bool active;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    final iconColor = active ? c.blue : c.muted;
    final labelColor = active ? c.ink : c.muted;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: active ? c.surface2 : Colors.transparent,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  GawaIcon(icon, size: 20, color: iconColor),
                  if (badge != null)
                    Positioned(
                      top: -5,
                      right: -10,
                      child: Container(
                        width: 14,
                        height: 14,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: c.coral,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          badge!,
                          style: const TextStyle(
                            fontFamily: kFontFamily,
                            fontSize: 8,
                            color: Colors.white,
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: labelColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
