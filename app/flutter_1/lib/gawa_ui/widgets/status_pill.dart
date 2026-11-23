import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';

/// Ports `.status` and its `.overdue/.today/.soon/.paid/.pending` variants.
/// Background uses `color-mix(... 12%, transparent)` ⇒ the accent at 12% alpha.
class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.kind, required this.label});

  final String kind;
  final String label;

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);

    Color fg;
    Color bg;
    switch (kind) {
      case 'overdue':
        fg = c.red;
        bg = c.red.withValues(alpha: 0.12);
      case 'today':
      case 'soon':
        fg = c.amber;
        bg = c.amber.withValues(alpha: 0.12);
      case 'paid':
        fg = c.green;
        bg = c.green.withValues(alpha: 0.12);
      case 'pending':
        fg = c.blue;
        bg = c.surface2; // only color overridden for .pending
      default:
        fg = c.muted;
        bg = c.surface2;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: kFontFamily,
          fontSize: 9,
          fontWeight: FontWeight.w800,
          color: fg,
        ),
      ),
    );
  }
}
