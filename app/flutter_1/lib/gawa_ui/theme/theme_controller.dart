import 'package:flutter/widgets.dart';

import 'tokens.dart';

/// Holds the app-wide light/dark flag. This mirrors the React app's
/// `const [dark, setDark] = useState(false)` that was prop-drilled from `App`.
class ThemeController extends ChangeNotifier {
  ThemeController({bool dark = false}) : _dark = dark;

  bool _dark;
  bool get dark => _dark;

  GawaColors get colors => _dark ? GawaColors.dark : GawaColors.light;

  void toggle() {
    _dark = !_dark;
    notifyListeners();
  }

  set dark(bool value) {
    if (value == _dark) return;
    _dark = value;
    notifyListeners();
  }
}

/// Exposes [ThemeController] (and the resolved [GawaColors]) down the tree and
/// rebuilds dependents when the theme flips.
class ThemeScope extends InheritedNotifier<ThemeController> {
  const ThemeScope({
    super.key,
    required ThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  static ThemeController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ThemeScope>();
    assert(scope != null, 'ThemeScope not found in widget tree');
    return scope!.notifier!;
  }

  /// Resolved color tokens for the current mode.
  static GawaColors colorsOf(BuildContext context) => of(context).colors;
}
