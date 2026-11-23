import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import 'dashed_border.dart';
import 'gawa_icon.dart';

const TextStyle _label = TextStyle(
  fontFamily: kFontFamily,
  fontSize: 12,
  fontWeight: FontWeight.w800,
);

/// Shared tap target with the rounded 14px shape from `.primary/.secondary`.
Widget _button({
  required Widget child,
  required VoidCallback? onTap,
  required EdgeInsets padding,
  Color? background,
  BoxBorder? border,
  double radius = 14,
  bool fullWidth = false,
}) {
  return Material(
    color: background ?? Colors.transparent,
    borderRadius: BorderRadius.circular(radius),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: fullWidth ? double.infinity : null,
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: border,
        ),
        child: child,
      ),
    ),
  );
}

Widget _row(Color color, String label, GawaIconName? icon) {
  final text = Text(label, style: _label.copyWith(color: color));
  if (icon == null) return text;
  return Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      GawaIcon(icon, size: 20, color: color),
      const SizedBox(width: 7),
      text,
    ],
  );
}

/// `.primary` — solid blue, white text. `small` tightens padding (`.primary.small`).
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.small = false,
    this.fullWidth = false,
  });

  final String label;
  final GawaIconName? icon;
  final VoidCallback? onTap;
  final bool small;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    return _button(
      onTap: onTap,
      background: c.blue,
      fullWidth: fullWidth,
      padding: small
          ? const EdgeInsets.symmetric(horizontal: 16, vertical: 11)
          : const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
      child: Center(child: _row(Colors.white, label, icon)),
    );
  }
}

/// `.secondary` — surface2 fill, blue text. The [outlined] variant matches the
/// `.expense-buttons .secondary` override (surface fill, ink text, line border).
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.outlined = false,
    this.fullWidth = false,
  });

  final String label;
  final GawaIconName? icon;
  final VoidCallback? onTap;
  final bool outlined;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    return _button(
      onTap: onTap,
      background: outlined ? c.surface : c.surface2,
      border: outlined ? Border.all(color: c.line) : null,
      fullWidth: fullWidth,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
      child: Center(child: _row(outlined ? c.ink : c.blue, label, icon)),
    );
  }
}

/// `.outline-wide` — full-width, dashed blue border, transparent, 18px top margin.
class OutlineWideButton extends StatelessWidget {
  const OutlineWideButton({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
  });

  final String label;
  final GawaIconName? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: DashedRRect(
        color: c.blue,
        radius: 14,
        child: _button(
          onTap: onTap,
          fullWidth: true,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          child: Center(child: _row(c.blue, label, icon)),
        ),
      ),
    );
  }
}
