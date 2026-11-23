import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import '../theme/tokens.dart';
import 'gawa_icon.dart';

/// `.group-switcher` — the "VIEWING / group name" button plus its floating
/// `.group-menu` dropdown. The menu is an [OverlayEntry] anchored under the
/// button (CSS used `position:absolute` + `z-index` to float over the page).
class GroupSwitcher extends StatefulWidget {
  const GroupSwitcher({
    super.key,
    required this.current,
    required this.options,
    required this.onChanged,
  });

  final String current;
  final List<String> options;
  final ValueChanged<String> onChanged;

  @override
  State<GroupSwitcher> createState() => _GroupSwitcherState();
}

class _GroupSwitcherState extends State<GroupSwitcher> {
  final LayerLink _link = LayerLink();
  OverlayEntry? _entry;
  bool get _open => _entry != null;

  void _toggle() => _open ? _close() : _openMenu();

  void _close() {
    _entry?.remove();
    _entry = null;
    if (mounted) setState(() {});
  }

  void _openMenu() {
    final c = ThemeScope.colorsOf(context);
    _entry = OverlayEntry(
      builder: (_) => Stack(
        children: [
          // Tap-outside scrim.
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _close,
            ),
          ),
          CompositedTransformFollower(
            link: _link,
            showWhenUnlinked: false,
            offset: const Offset(0, 54 + 8), // button height + gap
            child: Align(
              alignment: Alignment.topLeft,
              child: _Menu(
                colors: c,
                current: widget.current,
                options: widget.options,
                onSelect: (name) {
                  widget.onChanged(name);
                  _close();
                },
              ),
            ),
          ),
        ],
      ),
    );
    Overlay.of(context).insert(_entry!);
    setState(() {});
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
        behavior: HitTestBehavior.opaque,
        child: Container(
          constraints: const BoxConstraints(minWidth: 168),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: c.surface,
            border: Border.all(color: c.line),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'VIEWING',
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontSize: 8,
                      fontWeight: FontWeight.w800,
                      letterSpacing: emSpacing(0.12, 8),
                      color: c.muted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.current,
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: c.ink,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 18),
              GawaIcon(GawaIconName.chevron, size: 18, color: c.ink),
            ],
          ),
        ),
      ),
    );
  }
}

class _Menu extends StatelessWidget {
  const _Menu({
    required this.colors,
    required this.current,
    required this.options,
    required this.onSelect,
  });

  final GawaColors colors;
  final String current;
  final List<String> options;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 230,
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
            for (final name in options)
              _MenuItem(
                colors: c,
                name: name,
                active: name == current,
                onTap: () => onSelect(name),
              ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.colors,
    required this.name,
    required this.active,
    required this.onTap,
  });

  final GawaColors colors;
  final String name;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: active ? c.surface2 : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: c.surface2,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Text(
                name == 'All groups' ? '◎' : name[0],
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: c.blue,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                name,
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: c.ink,
                ),
              ),
            ),
            if (active) GawaIcon(GawaIconName.check, size: 16, color: c.blue),
          ],
        ),
      ),
    );
  }
}
