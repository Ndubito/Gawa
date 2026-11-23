import 'package:flutter/widgets.dart';

/// Design tokens ported 1:1 from the `.light` / `.dark` blocks in the original
/// `src/index.css`. Those blocks override the `:root` defaults, so these are the
/// values that were actually painted in the running web app.
///
/// Values that `.light` / `.dark` do not override fall back to the `:root`
/// defaults (e.g. `blue2`, `navy` in light, `coral` in both).
@immutable
class GawaColors {
  const GawaColors({
    required this.blue,
    required this.blue2,
    required this.navy,
    required this.ink,
    required this.muted,
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.line,
    required this.coral,
    required this.green,
    required this.amber,
    required this.red,
    required this.shadow,
    required this.cardShadow,
    required this.isDark,
  });

  final Color blue;
  final Color blue2;
  final Color navy;
  final Color ink;
  final Color muted;
  final Color bg;
  final Color surface;
  final Color surface2;
  final Color line;
  final Color coral;
  final Color green;
  final Color amber;
  final Color red;

  /// `--shadow`
  final List<BoxShadow> shadow;

  /// `--card-shadow`
  final List<BoxShadow> cardShadow;

  final bool isDark;

  /// `.light` block (+ unoverridden `:root` defaults).
  static const GawaColors light = GawaColors(
    isDark: false,
    blue: Color(0xFF2F6BFF), // :root
    blue2: Color(0xFF5A8CFF), // :root
    navy: Color(0xFF0B1631), // :root
    ink: Color(0xFF12203F), // :root (not overridden in .light)
    muted: Color(0xFF687078),
    bg: Color(0xFFF7F7F5),
    surface: Color(0xFFFFFFFF),
    surface2: Color(0xFFF1F2F0),
    line: Color(0xFFE3E4E1),
    coral: Color(0xFFFF8066), // :root
    green: Color(0xFF147B50),
    amber: Color(0xFF946000),
    red: Color(0xFFB93645),
    // --shadow: 0 16px 50px rgba(15,23,42,.09)
    shadow: [
      BoxShadow(
        color: Color(0x170F172A),
        offset: Offset(0, 16),
        blurRadius: 50,
      ),
    ],
    // --card-shadow: 0 7px 24px rgba(15,23,42,.06)
    cardShadow: [
      BoxShadow(
        color: Color(0x0F0F172A),
        offset: Offset(0, 7),
        blurRadius: 24,
      ),
    ],
  );

  /// `.dark` block (+ unoverridden `:root` defaults).
  static const GawaColors dark = GawaColors(
    isDark: true,
    blue: Color(0xFF4D7FFF),
    blue2: Color(0xFF5A8CFF), // :root (not overridden)
    navy: Color(0xFF0B1631), // :root
    ink: Color(0xFFF5F6F4),
    muted: Color(0xFF929792),
    bg: Color(0xFF090A09),
    surface: Color(0xFF121312),
    surface2: Color(0xFF1B1D1B),
    line: Color(0xFF292B29),
    coral: Color(0xFFFF8066), // :root
    green: Color(0xFF50CC96),
    amber: Color(0xFFF1BA60),
    red: Color(0xFFF27D89),
    // --shadow: 0 18px 55px rgba(0,0,0,.42)
    shadow: [
      BoxShadow(
        color: Color(0x6B000000),
        offset: Offset(0, 18),
        blurRadius: 55,
      ),
    ],
    // --card-shadow: 0 10px 30px rgba(0,0,0,.24)
    cardShadow: [
      BoxShadow(
        color: Color(0x3D000000),
        offset: Offset(0, 10),
        blurRadius: 30,
      ),
    ],
  );
}
