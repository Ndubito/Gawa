import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// The shared card surface: `background var(--surface)`, `1px var(--line)`
/// border, rounded corners, `--card-shadow`. Matches `.attention-card`,
/// `.upcoming-card`, `.bill-row`, `.subscription-card`, `.members-card`.
BoxDecoration cardDecoration(GawaColors c, {double radius = 20}) {
  return BoxDecoration(
    color: c.surface,
    border: Border.all(color: c.line),
    borderRadius: BorderRadius.circular(radius),
    boxShadow: c.cardShadow,
  );
}
