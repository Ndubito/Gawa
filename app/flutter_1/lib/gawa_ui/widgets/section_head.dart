import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import 'gawa_icon.dart';

/// `.section-head` — a bold 15px title (optionally with a red alert dot and/or a
/// muted small suffix) and an optional blue trailing action with a chevron/arrow.
/// Carries the CSS `margin: 26px 0 12px`.
class SectionHead extends StatelessWidget {
  const SectionHead({
    super.key,
    required this.title,
    this.alertDot = false,
    this.smallSuffix,
    this.trailingLabel,
    this.trailingArrow = false,
    this.onTrailing,
  });

  final String title;
  final bool alertDot;
  final String? smallSuffix;
  final String? trailingLabel;
  final bool trailingArrow;
  final VoidCallback? onTrailing;

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);

    final left = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (alertDot) ...[
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: c.red, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
        ],
        Text(
          title,
          style: TextStyle(
            fontFamily: kFontFamily,
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: c.ink,
          ),
        ),
        if (smallSuffix != null) ...[
          const SizedBox(width: 8),
          Text(
            smallSuffix!,
            style: TextStyle(
              fontFamily: kFontFamily,
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: c.muted,
            ),
          ),
        ],
      ],
    );

    return Padding(
      padding: const EdgeInsets.only(top: 26, bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          left,
          if (trailingLabel != null)
            GestureDetector(
              onTap: onTrailing,
              behavior: HitTestBehavior.opaque,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    trailingLabel!,
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: c.blue,
                    ),
                  ),
                  if (trailingArrow) ...[
                    const SizedBox(width: 2),
                    GawaIcon(GawaIconName.arrow, size: 16, color: c.blue),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}
