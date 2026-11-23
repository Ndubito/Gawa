import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';

/// Circular initials avatar. Ports `.avatar` + `.tone-1/2/3` from index.css.
///
/// The four tone palettes are fixed brand colors (they do not change between
/// light and dark in the original CSS); only the 2px border tracks `--surface`.
class Avatar extends StatelessWidget {
  const Avatar({
    super.key,
    required this.name,
    this.tone = 0,
    this.size = 42,
    this.fontSize = 11,
  });

  final String name;
  final int tone;
  final double size;
  final double fontSize;

  static const List<Color> _bg = [
    Color(0xFFDCE7FF), // tone-0 (default .avatar)
    Color(0xFFFEE5D4), // tone-1
    Color(0xFFD8F4E7), // tone-2
    Color(0xFFECE1FF), // tone-3
  ];
  static const List<Color> _fg = [
    Color(0xFF31599D),
    Color(0xFF9C5128),
    Color(0xFF236D52),
    Color(0xFF6E46A7),
  ];

  String get _initials {
    final parts = name.split(' ').where((p) => p.isNotEmpty);
    final joined = parts.map((p) => p[0]).join();
    return joined.length > 2 ? joined.substring(0, 2) : joined;
  }

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    final i = tone % 4;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _bg[i],
        shape: BoxShape.circle,
        border: Border.all(color: c.surface, width: 2),
      ),
      child: Text(
        _initials,
        style: TextStyle(
          fontFamily: kFontFamily,
          color: _fg[i],
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          height: 1,
        ),
      ),
    );
  }
}
