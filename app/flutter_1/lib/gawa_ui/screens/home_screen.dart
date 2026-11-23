import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../models/sample_data.dart';
import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import '../theme/tokens.dart';
import '../widgets/add_menu.dart';
import '../widgets/avatar.dart';
import '../widgets/dashed_border.dart';
import '../widgets/gawa_icon.dart';
import '../widgets/group_switcher.dart';
import '../widgets/payment_card.dart';
import '../widgets/rise.dart';
import '../widgets/section_head.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onViewGroup});

  final VoidCallback onViewGroup;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _group = 'All groups';
  String? _expanded; // 'rent' | 'netflix' | null

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    final balance = kBalances[_group]!;
    final net = balance[0];
    final owe = balance[1];
    final owed = balance[2];

    final showAttention = _group == 'All groups' || _group == 'Kilimani flat';
    final showUpcoming = _group == 'All groups' || _group == 'Family Netflix';

    final children = <Widget>[
      // .home-controls
      Padding(
        padding: const EdgeInsets.only(bottom: 22),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GroupSwitcher(
              current: _group,
              options: kGroupNames,
              onChanged: (g) => setState(() => _group = g),
            ),
            const AddMenu(),
          ],
        ),
      ),
      // .welcome
      Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'MONDAY, 10 JUNE',
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: emSpacing(0.16, 10),
                color: c.blue,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _group == 'All groups' ? 'Habari, Malaika' : _group,
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 25,
                height: 1.1,
                fontWeight: FontWeight.w700,
                letterSpacing: emSpacing(-0.04, 25),
                color: c.ink,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              _group == 'All groups'
                  ? 'Everything’s looking good.'
                  : 'Showing balances for $_group.',
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 14,
                color: c.muted,
              ),
            ),
          ],
        ),
      ),
      // .balance-card
      _BalanceCard(
        colors: c,
        label: _group == 'All groups' ? 'YOUR BALANCE' : _group.toUpperCase(),
        net: net,
        subtitle: owed == 'KES 0'
            ? 'Your next share is ready to clear'
            : 'Nice — you’re in the green',
        owe: owe,
        owed: owed,
      ),
      if (showAttention) ...[
        SectionHead(
          title: 'Needs attention',
          alertDot: true,
          trailingLabel: 'See all',
          trailingArrow: true,
          onTrailing: () {},
        ),
        PaymentCard(
          leading: const Avatar(name: 'Wanjiku', tone: 0),
          title: 'Kilimani flat rent',
          subtitle: '2 days overdue',
          amount: 'KES 2,000',
          expanded: _expanded == 'rent',
          onToggle: () => setState(
            () => _expanded = _expanded == 'rent' ? null : 'rent',
          ),
          expandedChild: ExpenseActions(
            dueLabel: 'Due 8 June',
            onGroup: widget.onViewGroup,
          ),
        ),
      ],
      if (showUpcoming) ...[
        SectionHead(
          title: 'Coming up',
          trailingLabel: 'June',
          trailingArrow: true,
          onTrailing: () {},
        ),
        PaymentCard(
          leading: const DateTile(day: '14', month: 'JUN'),
          title: 'Family Netflix',
          subtitle: 'Due in 4 days',
          amount: 'KES 550',
          expanded: _expanded == 'netflix',
          onToggle: () => setState(
            () => _expanded = _expanded == 'netflix' ? null : 'netflix',
          ),
          expandedChild: ExpenseActions(
            dueLabel: 'Due 14 June',
            onGroup: widget.onViewGroup,
          ),
        ),
      ],
      if (_group == 'Diani trip') _SettledState(colors: c),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: riseAll(children),
    );
  }
}

/// `.balance-card` — gradient hero with the net balance and owe/owed split.
class _BalanceCard extends StatelessWidget {
  const _BalanceCard({
    required this.colors,
    required this.label,
    required this.net,
    required this.subtitle,
    required this.owe,
    required this.owed,
  });

  final GawaColors colors;
  final String label;
  final String net;
  final String subtitle;
  final String owe;
  final String owed;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    final decoration = c.isDark
        ? BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF171918), Color(0xFF0D0E0D)],
            ),
            border: Border.all(color: const Color(0xFF2D302E)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x7A000000),
                offset: Offset(0, 20),
                blurRadius: 55,
              ),
            ],
          )
        : BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF163D9A), Color(0xFF2F6BFF), Color(0xFF6A91FF)],
              stops: [0.0, 0.7, 1.0],
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x382F6BFF),
                offset: Offset(0, 24),
                blurRadius: 60,
              ),
            ],
          );

    final glowColor = c.isDark
        ? const Color(0xFF4D7FFF).withValues(alpha: 0.18)
        : Colors.white.withValues(alpha: 0.16);

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        decoration: decoration,
        child: Stack(
          children: [
            Positioned(
              right: -60,
              top: -100,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    color: glowColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: emSpacing(0.15, 10),
                      color: Colors.white.withValues(alpha: 0.75),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    net,
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      letterSpacing: emSpacing(-0.05, 34),
                      color: Colors.white,
                      fontFeatures: kTabularNums,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontSize: 13,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 26),
                  Container(
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: Colors.white.withValues(alpha: 0.2),
                        ),
                      ),
                    ),
                    padding: const EdgeInsets.only(top: 22),
                    child: Row(
                      children: [
                        Expanded(
                          child: _SplitCell(
                            dotColor: const Color(0xFFFFC268),
                            label: 'You owe',
                            amount: owe,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: _SplitCell(
                            dotColor: const Color(0xFF5BE2AD),
                            label: 'You’re owed',
                            amount: owed,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SplitCell extends StatelessWidget {
  const _SplitCell({
    required this.dotColor,
    required this.label,
    required this.amount,
  });

  final Color dotColor;
  final String label;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 13,
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              amount,
              style: const TextStyle(
                fontFamily: kFontFamily,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                fontFeatures: kTabularNums,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// `.settled-state` — the "All settled for now" empty state (Diani trip).
class _SettledState extends StatelessWidget {
  const _SettledState({required this.colors});

  final GawaColors colors;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: DashedRRect(
        color: c.line,
        radius: 20,
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: c.green.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: GawaIcon(GawaIconName.check, size: 18, color: c.green),
              ),
              const SizedBox(height: 12),
              Text(
                'All settled for now',
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: c.ink,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Your Diani trip balance is coming back to you.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 11,
                  color: c.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
