import 'package:flutter/material.dart';

import 'tokens.dart';

/// Font family bundled in `pubspec.yaml`.
const String kFontFamily = 'Manrope';

/// `font-variant-numeric: tabular-nums` — used on every money figure so columns
/// of KES amounts stay aligned, matching the web app.
const List<FontFeature> kTabularNums = [FontFeature.tabularFigures()];

/// Builds a Material [ThemeData] whose defaults match the Gawa tokens: Manrope
/// everywhere, ink text, and the page background. Per-element styling is done
/// locally in each widget (as the original did with scoped CSS), so this only
/// sets the baseline.
ThemeData buildTheme(GawaColors c) {
  final base = c.isDark ? ThemeData.dark() : ThemeData.light();
  return base.copyWith(
    scaffoldBackgroundColor: c.bg,
    canvasColor: c.bg,
    splashFactory: InkRipple.splashFactory,
    textTheme: base.textTheme.apply(
      fontFamily: kFontFamily,
      bodyColor: c.ink,
      displayColor: c.ink,
    ),
    textSelectionTheme: TextSelectionThemeData(cursorColor: c.blue),
  );
}

/// Converts a CSS `em` letter-spacing (relative to font size) into the logical
/// pixels Flutter expects. CSS `letter-spacing: -.05em` at 42px ⇒ -2.1px.
double emSpacing(double em, double fontSize) => em * fontSize;
