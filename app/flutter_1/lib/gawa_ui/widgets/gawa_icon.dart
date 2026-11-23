import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// The icon set from the React `Icon` component. Names map 1:1.
enum GawaIconName {
  home,
  bill,
  group,
  bell,
  plus,
  arrow,
  check,
  sun,
  moon,
  more,
  expand,
  chevron,
}

/// Inner SVG markup for each icon — copied verbatim from the `paths` record in
/// `src/App.tsx`. The outer `<svg>` (viewBox, stroke, caps) is added in [_svg].
const Map<GawaIconName, String> _paths = {
  GawaIconName.home:
      '<path d="M3 10.5 12 3l9 7.5"/><path d="M5 9.5V21h14V9.5M9 21v-7h6v7"/>',
  GawaIconName.bill:
      '<path d="M5 3h14v18l-3-2-4 2-4-2-3 2V3Z"/><path d="M9 8h6M9 12h6"/>',
  GawaIconName.group:
      '<circle cx="9" cy="8" r="3"/><circle cx="17" cy="9" r="2.5"/><path d="M3 20c.4-4 2.4-6 6-6s5.6 2 6 6M15 15c3.2-.2 5.2 1.5 6 4.5"/>',
  GawaIconName.bell:
      '<path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9Z"/><path d="M10 21h4"/>',
  GawaIconName.plus: '<path d="M12 5v14M5 12h14"/>',
  GawaIconName.arrow: '<path d="m9 18 6-6-6-6"/>',
  GawaIconName.check: '<path d="m5 12 4 4L19 6"/>',
  GawaIconName.sun:
      '<circle cx="12" cy="12" r="4"/><path d="M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4"/>',
  GawaIconName.moon: '<path d="M20.5 15.5A8.5 8.5 0 0 1 8.5 3.5a8.5 8.5 0 1 0 12 12Z"/>',
  GawaIconName.more:
      '<circle cx="5" cy="12" r="1"/><circle cx="12" cy="12" r="1"/><circle cx="19" cy="12" r="1"/>',
  GawaIconName.expand:
      '<path d="M8 3H3v5M16 3h5v5M8 21H3v-5M16 21h5v-5"/><path d="m3 8 6-6M21 8l-6-6M3 16l6 6M21 16l-6 6"/>',
  GawaIconName.chevron: '<path d="m7 9 5 5 5-5"/>',
};

String _svg(GawaIconName name) =>
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" '
    'fill="none" stroke="currentColor" stroke-width="1.8" '
    'stroke-linecap="round" stroke-linejoin="round">${_paths[name]}</svg>';

/// Renders a Gawa icon from its original SVG path data.
///
/// `stroke="currentColor"` resolves to [color] when given, otherwise to the
/// ambient text color (matching CSS `currentColor` semantics).
class GawaIcon extends StatelessWidget {
  const GawaIcon(this.name, {super.key, this.size = 20, this.color});

  final GawaIconName name;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final resolved =
        color ?? DefaultTextStyle.of(context).style.color ?? const Color(0xFF12203F);
    return SvgPicture.string(
      _svg(name),
      width: size,
      height: size,
      theme: SvgTheme(currentColor: resolved),
    );
  }
}
