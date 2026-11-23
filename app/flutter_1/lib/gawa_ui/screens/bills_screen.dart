import 'package:flutter/material.dart';

import '../models/bill.dart';
import '../models/sample_data.dart';
import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import '../theme/tokens.dart';
import '../widgets/avatar.dart';
import '../widgets/buttons.dart';
import '../widgets/dashed_border.dart';
import '../widgets/gawa_icon.dart';
import '../widgets/rise.dart';
import '../widgets/status_pill.dart';

class BillsScreen extends StatefulWidget {
  const BillsScreen({super.key});

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen> {
  String _tab = 'owe';

  String _statusLabel(String kind) {
    if (kind == 'soon') return 'This week';
    return kind[0].toUpperCase() + kind.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    final owe = _tab == 'owe';

    final children = <Widget>[
      // .title-row
      Padding(
        padding: const EdgeInsets.only(bottom: 28),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'YOUR MONEY',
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
                    'Bills',
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontSize: 27,
                      height: 1.1,
                      fontWeight: FontWeight.w700,
                      letterSpacing: emSpacing(-0.04, 27),
                      color: c.ink,
                    ),
                  ),
                ],
              ),
            ),
            PrimaryButton(
              label: 'Add',
              icon: GawaIconName.plus,
              small: true,
              onTap: () {},
            ),
          ],
        ),
      ),
      // .tabs
      _Tabs(
        colors: c,
        tab: _tab,
        onSelect: (t) => setState(() => _tab = t),
      ),
      const SizedBox(height: 16),
      // .summary-strip
      _SummaryStrip(colors: c, owe: owe),
      // bill groups
      _BillGroup(
        colors: c,
        label: 'OVERDUE · 1',
        labelColor: c.red,
        dotColor: c.red,
        rows: [kBills[0]],
        statusLabel: _statusLabel,
      ),
      _BillGroup(
        colors: c,
        label: 'DUE TODAY · 1',
        labelColor: c.amber,
        dotColor: c.amber,
        rows: [kBills[1]],
        statusLabel: _statusLabel,
      ),
      _BillGroup(
        colors: c,
        label: 'THIS WEEK · 2',
        labelColor: c.muted,
        dotColor: null,
        rows: [kBills[2], kBills[3]],
        statusLabel: _statusLabel,
      ),
      // .history
      _HistoryButton(colors: c),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: riseAll(children),
    );
  }
}

/// `.tabs` — glassy segmented control (I owe / Owed to me) with count badges.
class _Tabs extends StatelessWidget {
  const _Tabs({required this.colors, required this.tab, required this.onSelect});

  final GawaColors colors;
  final String tab;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    final dark = c.isDark;
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: dark
              ? Colors.white.withValues(alpha: 0.09)
              : Colors.white.withValues(alpha: 0.65),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: dark
              ? [
                  Colors.white.withValues(alpha: 0.08),
                  Colors.white.withValues(alpha: 0.025),
                ]
              : [
                  Colors.white.withValues(alpha: 0.78),
                  const Color(0xFFEBF0F8).withValues(alpha: 0.55),
                ],
        ),
        boxShadow: [
          BoxShadow(
            color: dark ? const Color(0x47000000) : const Color(0x171E325A),
            offset: const Offset(0, 12),
            blurRadius: 32,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _TabButton(
              colors: c,
              label: 'I owe',
              count: '3',
              active: tab == 'owe',
              onTap: () => onSelect('owe'),
            ),
          ),
          Expanded(
            child: _TabButton(
              colors: c,
              label: 'Owed to me',
              count: '4',
              active: tab == 'owed',
              onTap: () => onSelect('owed'),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.colors,
    required this.label,
    required this.count,
    required this.active,
    required this.onTap,
  });

  final GawaColors colors;
  final String label;
  final String count;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: active
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: c.isDark
                    ? Colors.white.withValues(alpha: 0.1)
                    : Colors.white.withValues(alpha: 0.78),
                boxShadow: [
                  BoxShadow(
                    color: c.isDark
                        ? const Color(0x38000000)
                        : const Color(0x1A182B50),
                    offset: const Offset(0, 6),
                    blurRadius: 18,
                  ),
                ],
              )
            : null,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: active ? c.ink : c.muted,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: c.line,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(
                count,
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 9,
                  color: active ? c.ink : c.muted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// `.summary-strip` — gradient card with a big total and the liquid progress pill.
class _SummaryStrip extends StatelessWidget {
  const _SummaryStrip({required this.colors, required this.owe});

  final GawaColors colors;
  final bool owe;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    final decoration = c.isDark
        ? BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: c.line),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF171918), Color(0xFF101110)],
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x61000000),
                offset: Offset(0, 18),
                blurRadius: 50,
              ),
            ],
          )
        : BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: c.line),
            gradient: const LinearGradient(
              begin: Alignment(-0.6, -1),
              end: Alignment(0.6, 1),
              colors: [Color(0xFFFCFDFF), Color(0xFFFFFFFF)],
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1F2F6BFF),
                offset: Offset(0, 18),
                blurRadius: 48,
              ),
            ],
          );

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        constraints: const BoxConstraints(minHeight: 200),
        decoration: decoration,
        child: Stack(
          children: [
            // ::before decorative ring (top-right).
            Positioned(
              right: -44,
              top: -54,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: c.blue.withValues(alpha: 0.10),
                    width: 18,
                  ),
                ),
              ),
            ),
            // radial blue glow top-right.
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.8, -0.9),
                    radius: 0.6,
                    colors: [
                      (c.isDark ? const Color(0xFF4D7FFF) : const Color(0xFF2F6BFF))
                          .withValues(alpha: c.isDark ? 0.2 : 0.18),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    owe ? 'TOTAL TO PAY' : 'COMING TO YOU',
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      letterSpacing: emSpacing(0.1, 9),
                      color: c.muted,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    owe ? 'KES 4,400' : 'KES 9,750',
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      letterSpacing: emSpacing(-0.05, 34),
                      color: c.ink,
                      fontFeatures: kTabularNums,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    owe ? 'Across 5 open bills' : 'Across 4 incoming payments',
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontSize: 11,
                      color: c.muted,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: LiquidPill(
                          key: ValueKey(owe),
                          colors: c,
                          fraction: owe ? 0.40 : 0.75,
                        ),
                      ),
                      const SizedBox(width: 14),
                      SizedBox(
                        width: 62,
                        child: Text(
                          owe ? '2 of 5 paid' : '3 of 4 paid',
                          style: TextStyle(
                            fontFamily: kFontFamily,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: c.ink,
                          ),
                        ),
                      ),
                    ],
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

/// `.liquid-pill` — track with an animated blue fill that grows (scaleX 0→1)
/// and a one-shot shimmer sweep.
class LiquidPill extends StatefulWidget {
  const LiquidPill({super.key, required this.colors, required this.fraction});

  final GawaColors colors;
  final double fraction;

  @override
  State<LiquidPill> createState() => _LiquidPillState();
}

class _LiquidPillState extends State<LiquidPill> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1050),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.colors;
    return Container(
      height: 18,
      decoration: BoxDecoration(
        color: c.surface2,
        border: Border.all(color: c.line),
        borderRadius: BorderRadius.circular(99),
      ),
      padding: const EdgeInsets.all(3),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final fullWidth = constraints.maxWidth * widget.fraction;
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final grow = const Cubic(0.2, 0.75, 0.2, 1).transform(
                (_controller.value / 0.57).clamp(0.0, 1.0),
              );
              return Align(
                alignment: Alignment.centerLeft,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: SizedBox(
                    width: fullWidth * grow,
                    height: 12,
                    child: const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF245EE8),
                            Color(0xFF2F6BFF),
                            Color(0xFF75A0FF),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// `.bill-group` — a labeled stack of bill rows joined into one rounded card.
class _BillGroup extends StatelessWidget {
  const _BillGroup({
    required this.colors,
    required this.label,
    required this.labelColor,
    required this.dotColor,
    required this.rows,
    required this.statusLabel,
  });

  final GawaColors colors;
  final String label;
  final Color labelColor;
  final Color? dotColor;
  final List<Bill> rows;
  final String Function(String) statusLabel;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    final children = <Widget>[];
    for (var i = 0; i < rows.length; i++) {
      children.add(_BillRow(colors: c, bill: rows[i], statusLabel: statusLabel));
      if (i != rows.length - 1) {
        children.add(Divider(height: 1, thickness: 1, color: c.line));
      }
    }

    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (dotColor != null) ...[
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: dotColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                ],
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: emSpacing(0.12, 9),
                    color: labelColor,
                  ),
                ),
              ],
            ),
          ),
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: c.surface,
              border: Border.all(color: c.line),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}

class _BillRow extends StatelessWidget {
  const _BillRow({
    required this.colors,
    required this.bill,
    required this.statusLabel,
  });

  final GawaColors colors;
  final Bill bill;
  final String Function(String) statusLabel;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Avatar(name: bill.name, tone: bill.avatar),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  bill.item,
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${bill.name} · ${bill.date}',
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 11,
                    color: c.muted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                bill.amount,
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: c.ink,
                  fontFeatures: kTabularNums,
                ),
              ),
              const SizedBox(height: 5),
              StatusPill(kind: bill.kind, label: statusLabel(bill.kind)),
            ],
          ),
        ],
      ),
    );
  }
}

/// `.history` — dashed outline button linking to settled history.
class _HistoryButton extends StatelessWidget {
  const _HistoryButton({required this.colors});

  final GawaColors colors;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: DashedRRect(
        color: c.line,
        radius: 18,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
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
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Settled history',
                      style: TextStyle(
                        fontFamily: kFontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: c.ink,
                      ),
                    ),
                    Text(
                      '12 payments all cleared',
                      style: TextStyle(
                        fontFamily: kFontFamily,
                        fontSize: 11,
                        color: c.muted,
                      ),
                    ),
                  ],
                ),
              ),
              GawaIcon(GawaIconName.arrow, size: 20, color: c.ink),
            ],
          ),
        ),
      ),
    );
  }
}
