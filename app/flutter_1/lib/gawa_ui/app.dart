import 'package:flutter/material.dart';

import 'screens/bills_screen.dart';
import 'screens/group_screen.dart';
import 'screens/home_screen.dart';
import 'screens/system_panel.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';
import 'widgets/bottom_nav.dart';
import 'widgets/top_bar.dart';

/// Root widget. Owns the [ThemeController] and exposes it via [ThemeScope], so a
/// theme toggle rebuilds the whole app — mirroring `const [dark,setDark]` lifted
/// to the top of the React `App`.
class GawaApp extends StatefulWidget {
  const GawaApp({super.key});

  @override
  State<GawaApp> createState() => _GawaAppState();
}

class _GawaAppState extends State<GawaApp> {
  final ThemeController _theme = ThemeController();

  @override
  void dispose() {
    _theme.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ThemeScope(controller: _theme, child: const _AppView());
  }
}

class _AppView extends StatelessWidget {
  const _AppView();

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context); // rebuilds on toggle
    return MaterialApp(
      title: 'Gawa',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(c),
      home: const _Shell(),
    );
  }
}

class _Shell extends StatefulWidget {
  const _Shell();

  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> {
  String _screen = 'Home';
  bool _systemOpen = false;

  void _go(String s) => setState(() => _screen = s);

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);

    final Widget page = switch (_screen) {
      'Bills' => const BillsScreen(),
      'Group' => const GroupScreen(),
      _ => HomeScreen(onViewGroup: () => _go('Group')),
    };

    return Scaffold(
      backgroundColor: c.bg,
      body: Stack(
        children: [
          Column(
            children: [
              SafeArea(bottom: false, child: const TopBar()),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 26, 16, 110),
                  // Re-key per screen so the staggered entrance replays on switch.
                  child: KeyedSubtree(key: ValueKey(_screen), child: page),
                ),
              ),
              BottomNav(
                current: _screen,
                onSelect: _go,
                onMore: () => setState(() => _systemOpen = true),
              ),
            ],
          ),
          if (_systemOpen)
            SystemPanel(onClose: () => setState(() => _systemOpen = false)),
        ],
      ),
    );
  }
}
