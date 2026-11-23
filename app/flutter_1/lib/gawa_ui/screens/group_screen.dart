import 'package:flutter/material.dart';

import '../models/group_member.dart';
import '../models/sample_data.dart';
import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import '../theme/tokens.dart';
import '../widgets/avatar.dart';
import '../widgets/buttons.dart';
import '../widgets/decorations.dart';
import '../widgets/gawa_icon.dart';
import '../widgets/rise.dart';
import '../widgets/section_head.dart';
import '../widgets/split_ring.dart';

class GroupScreen extends StatelessWidget {
  const GroupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);

    final children = <Widget>[
      _GroupHero(colors: c),
      SectionHead(
        title: 'Members',
        smallSuffix: '4 people',
        trailingLabel: 'Manage',
        trailingArrow: true,
        onTrailing: () {},
      ),
      _MembersCard(colors: c, members: kGroupMembers),
      SectionHead(title: 'Subscription', trailingLabel: 'Edit', onTrailing: () {}),
      _SubscriptionCard(colors: c),
      OutlineWideButton(
        label: 'Add an expense',
        icon: GawaIconName.plus,
        onTap: () {},
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: riseAll(children),
    );
  }
}

/// `.group-hero` — centered group header with gradient icon and due date.
class _GroupHero extends StatelessWidget {
  const _GroupHero({required this.colors});

  final GawaColors colors;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      decoration: BoxDecoration(
        color: c.surface, // .light/.dark: .group-hero { background: var(--surface) }
        border: Border.all(color: c.line),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {},
                child: Text(
                  '←',
                  style: TextStyle(fontSize: 22, color: c.ink),
                ),
              ),
              _CircleMore(colors: c),
            ],
          ),
          Transform.translate(
            offset: const Offset(0, -10),
            child: _GroupIcon(colors: c),
          ),
          const SizedBox(height: 6),
          Text(
            'Family Netflix',
            style: TextStyle(
              fontFamily: kFontFamily,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: c.ink,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Monthly entertainment · Created by Wanjiku',
            style: TextStyle(
              fontFamily: kFontFamily,
              fontSize: 12,
              color: c.muted,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Due: 14 June',
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  letterSpacing: emSpacing(-0.02, 14),
                  color: c.ink,
                ),
              ),
              const SizedBox(width: 2),
              Text(
                '4 days',
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: c.blue,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GroupIcon extends StatelessWidget {
  const _GroupIcon({required this.colors});

  final GawaColors colors;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return SizedBox(
      width: 80,
      height: 80,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 70,
            height: 70,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFE22B40), Color(0xFFA70C20)],
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x33AA0C20),
                  offset: Offset(0, 14),
                  blurRadius: 28,
                ),
              ],
            ),
            child: const Text(
              'N',
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 34,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
          Positioned(
            right: -5,
            bottom: -4,
            child: Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: c.blue,
                shape: BoxShape.circle,
                border: Border.all(color: c.surface, width: 3),
              ),
              child: const Text(
                '4',
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 9,
                  color: Colors.white,
                  height: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// `.circle-more` — 42px circle button with the "more" (⋯) icon.
class _CircleMore extends StatelessWidget {
  const _CircleMore({required this.colors});

  final GawaColors colors;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 42,
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: c.surface,
          shape: BoxShape.circle,
          border: Border.all(color: c.line),
        ),
        child: GawaIcon(GawaIconName.more, size: 20, color: c.ink),
      ),
    );
  }
}

/// `.members-card` — list of members with share + status tag.
class _MembersCard extends StatelessWidget {
  const _MembersCard({required this.colors, required this.members});

  final GawaColors colors;
  final List<GroupMember> members;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      decoration: cardDecoration(c),
      child: Column(
        children: [
          for (var i = 0; i < members.length; i++)
            _MemberRow(
              colors: c,
              member: members[i],
              showDivider: i != members.length - 1,
            ),
        ],
      ),
    );
  }
}

class _MemberRow extends StatelessWidget {
  const _MemberRow({
    required this.colors,
    required this.member,
    required this.showDivider,
  });

  final GawaColors colors;
  final GroupMember member;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final c = colors;

    Widget tag;
    if (member.status == 'Paid') {
      tag = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GawaIcon(GawaIconName.check, size: 13, color: c.green),
          const SizedBox(width: 3),
          Text(
            'Paid',
            style: TextStyle(
              fontFamily: kFontFamily,
              fontSize: 9,
              fontWeight: FontWeight.w800,
              color: c.green,
            ),
          ),
        ],
      );
    } else if (member.status == 'Pending invite') {
      tag = Text(
        'Pending',
        style: TextStyle(fontFamily: kFontFamily, fontSize: 9, color: c.muted),
      );
    } else {
      tag = Text(
        'Share',
        style: TextStyle(fontFamily: kFontFamily, fontSize: 9, color: c.muted),
      );
    }

    return Container(
      decoration: BoxDecoration(
        border: showDivider
            ? Border(bottom: BorderSide(color: c.line))
            : null,
      ),
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          Avatar(name: member.name, tone: member.tone, size: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  member.status,
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 11,
                    color: c.muted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 76,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  member.share,
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                    fontFeatures: kTabularNums,
                  ),
                ),
                const SizedBox(height: 3),
                tag,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// `.subscription-card` — Netflix service tile, details, progress bar, ring.
class _SubscriptionCard extends StatelessWidget {
  const _SubscriptionCard({required this.colors});

  final GawaColors colors;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(c),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 45,
            height: 45,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFD7182A),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Text(
              'N',
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Netflix Premium',
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'KES 2,200 monthly · Renews 14th',
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 11,
                    color: c.muted,
                  ),
                ),
                const SizedBox(height: 8),
                // .progress
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    height: 5,
                    color: c.line,
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: 0.75,
                      child: Container(color: c.green),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '3 of 4 paid this month',
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 9,
                    color: c.muted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          const SplitRing(paid: 3),
        ],
      ),
    );
  }
}
