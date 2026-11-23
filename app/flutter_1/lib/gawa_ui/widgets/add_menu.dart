import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import '../theme/tokens.dart';
import 'gawa_icon.dart';

/// `.add-menu` — a 48px blue "+" trigger that rotates 45° when open and reveals
/// a right-aligned popover of quick actions (`.add-options`).
class AddMenu extends StatefulWidget {
  const AddMenu({super.key});

  @override
  State<AddMenu> createState() => _AddMenuState();
}

class _AddMenuState extends State<AddMenu> {
  final LayerLink _link = LayerLink();
  OverlayEntry? _entry;
  bool _open = false;

  static const List<List<String>> _options = [
    ['group', 'New group'],
    ['bill', 'Add expense'],
    ['group', 'Invite friend'],
  ];

  GawaIconName _icon(String n) =>
      n == 'bill' ? GawaIconName.bill : GawaIconName.group;

  void _toggle() => _open ? _close() : _openMenu();

  void _close() {
    _entry?.remove();
    _entry = null;
    setState(() => _open = false);
  }

  void _openMenu() {
    final c = ThemeScope.colorsOf(context);
    _entry = OverlayEntry(
      builder: (_) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _close,
            ),
          ),
          CompositedTransformFollower(
            link: _link,
            showWhenUnlinked: false,
            targetAnchor: Alignment.bottomRight,
            followerAnchor: Alignment.topRight,
            offset: const Offset(0, 9),
            child: _Options(colors: c, options: _options, icon: _icon, onPick: (_) => _close()),
          ),
        ],
      ),
    );
    Overlay.of(context).insert(_entry!);
    setState(() => _open = true);
  }

  @override
  void dispose() {
    _entry?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    return CompositedTransformTarget(
      link: _link,
      child: GestureDetector(
        onTap: _toggle,
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: c.blue,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF2F6BFF).withValues(alpha: 0.25),
                offset: const Offset(0, 10),
                blurRadius: 28,
              ),
            ],
          ),
          child: AnimatedRotation(
            turns: _open ? 0.125 : 0, // 45°
            duration: const Duration(milliseconds: 250),
            child: const Center(
              child: GawaIcon(GawaIconName.plus, size: 20, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

class _Options extends StatelessWidget {
  const _Options({
    required this.colors,
    required this.options,
    required this.icon,
    required this.onPick,
  });

  final GawaColors colors;
  final List<List<String>> options;
  final GawaIconName Function(String) icon;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 190,
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: c.surface,
          border: Border.all(color: c.line),
          borderRadius: BorderRadius.circular(16),
          boxShadow: c.shadow,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final opt in options)
              GestureDetector(
                onTap: () => onPick(opt[1]),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.all(9),
                  child: Row(
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: c.surface2,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: GawaIcon(icon(opt[0]), size: 16, color: c.blue),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        opt[1],
                        style: TextStyle(
                          fontFamily: kFontFamily,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: c.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
