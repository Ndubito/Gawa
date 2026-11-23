import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import 'buttons.dart';
import 'decorations.dart';
import 'gawa_icon.dart';

/// `.date-tile` — the small blue "14 / JUN" tile used as a payment-card leading.
class DateTile extends StatelessWidget {
  const DateTile({super.key, required this.day, required this.month});

  final String day;
  final String month;

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    return Container(
      width: 48,
      height: 54,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: c.surface2,
        borderRadius: BorderRadius.circular(14),
      ),
      // scaleDown guards against font-metric variance; on-device (Manrope) the
      // content fits at natural size, so nothing scales.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              day,
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 18,
                height: 1,
                fontWeight: FontWeight.w700,
                color: c.ink, // .light/.dark: .date-tile { color: var(--ink) }
              ),
            ),
            Text(
              month,
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 8,
                fontWeight: FontWeight.w800,
                color: c.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// `.payment-card` — an expandable attention/upcoming card. Header (`.payment-main`)
/// toggles; the chevron rotates 180° and [expandedChild] (`.expense-actions`)
/// animates open below a divider.
class PaymentCard extends StatelessWidget {
  const PaymentCard({
    super.key,
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.expanded,
    required this.onToggle,
    required this.expandedChild,
  });

  final Widget leading;
  final String title;
  final String subtitle;
  final String amount;
  final bool expanded;
  final VoidCallback onToggle;
  final Widget expandedChild;

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: cardDecoration(c),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: onToggle,
            behavior: HitTestBehavior.opaque,
            child: Container(
              constraints: const BoxConstraints(minHeight: 72),
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  leading,
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontFamily: kFontFamily,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: c.ink,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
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
                  Text(
                    amount,
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      letterSpacing: emSpacing(-0.03, 18),
                      color: c.ink,
                      fontFeatures: kTabularNums,
                    ),
                  ),
                  const SizedBox(width: 10),
                  AnimatedRotation(
                    turns: expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: GawaIcon(GawaIconName.chevron, size: 17, color: c.muted),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 280),
            curve: const Cubic(0.2, 0.8, 0.2, 1),
            alignment: Alignment.topCenter,
            child: expanded ? expandedChild : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

/// `.expense-actions` — the drawer revealed under an expanded payment card.
class ExpenseActions extends StatelessWidget {
  const ExpenseActions({super.key, required this.dueLabel, required this.onGroup});

  final String dueLabel;
  final VoidCallback onGroup;

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.surface2,
        border: Border(top: BorderSide(color: c.line)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Pay directly with M-Pesa',
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 10,
                    color: c.muted,
                  ),
                ),
                Text(
                  dueLabel,
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Expanded(
                child: SecondaryButton(
                  label: 'Group details',
                  outlined: true,
                  onTap: onGroup,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: PrimaryButton(label: 'Settle bill', onTap: () {}),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
