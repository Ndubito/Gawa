import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../models/sample_data.dart';
import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';
import '../theme/tokens.dart';
import '../widgets/avatar.dart';
import '../widgets/buttons.dart';
import '../widgets/split_ring.dart';
import '../widgets/status_pill.dart';

/// `.system-overlay` + `aside` — the slide-in design-system drawer opened from
/// the "More" tab. Tapping the scrim closes it.
class SystemPanel extends StatefulWidget {
  const SystemPanel({super.key, required this.onClose});

  final VoidCallback onClose;

  @override
  State<SystemPanel> createState() => _SystemPanelState();
}

class _SystemPanelState extends State<SystemPanel> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 350),
  )..forward();

  late final Animation<Offset> _slide = Tween<Offset>(
    begin: const Offset(1, 0),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    final width = MediaQuery.of(context).size.width;
    final panelWidth = width < 620 ? width : 620.0;

    return Positioned.fill(
      child: Stack(
        children: [
          // Scrim with blur.
          Positioned.fill(
            child: GestureDetector(
              onTap: widget.onClose,
              child: FadeTransition(
                opacity: _controller,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                  child: Container(color: const Color(0x8C040A19)),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: SlideTransition(
              position: _slide,
              child: GestureDetector(
                onTap: () {}, // swallow taps inside the panel
                child: Container(
                  width: panelWidth,
                  height: double.infinity,
                  color: c.bg,
                  child: SafeArea(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(18),
                      child: _PanelBody(colors: c, onClose: widget.onClose),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PanelBody extends StatelessWidget {
  const _PanelBody({required this.colors, required this.onClose});

  final GawaColors colors;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CALM COBALT',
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
                  'Gawa design system',
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: onClose,
              child: Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: c.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: c.line),
                ),
                child: Text(
                  '×',
                  style: TextStyle(fontSize: 22, color: c.ink, height: 1),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'A shared token and component foundation for all 12 product surfaces. '
          'Warm, direct and never shaming.',
          style: TextStyle(
            fontFamily: kFontFamily,
            fontSize: 13,
            height: 1.7,
            color: c.muted,
          ),
        ),
        _Heading(colors: c, text: 'Core components'),
        _ComponentDemo(colors: c),
        _Heading(colors: c, text: 'Product coverage'),
        _SpecGrid(colors: c),
        _Heading(colors: c, text: 'Tokens'),
        _Swatches(colors: c),
        const SizedBox(height: 16),
        _TokenLines(colors: c),
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.colors, required this.text});

  final GawaColors colors;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 12),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: kFontFamily,
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: colors.ink,
        ),
      ),
    );
  }
}

class _ComponentDemo extends StatelessWidget {
  const _ComponentDemo({required this.colors});

  final GawaColors colors;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: c.surface,
        border: Border.all(color: c.line),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          PrimaryButton(label: 'Primary action', onTap: () {}),
          SecondaryButton(label: 'Secondary', onTap: () {}),
          const StatusPill(kind: 'overdue', label: 'Overdue'),
          const StatusPill(kind: 'soon', label: 'Due soon'),
          const StatusPill(kind: 'paid', label: 'Paid'),
          const Avatar(name: 'WK'),
          const SplitRing(),
        ],
      ),
    );
  }
}

class _SpecGrid extends StatelessWidget {
  const _SpecGrid({required this.colors});

  final GawaColors colors;

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return Column(
      children: [
        for (final spec in kSystemSpecs)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: c.surface,
              border: Border.all(color: c.line),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  spec[0],
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  spec[1],
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 10,
                    height: 1.5,
                    color: c.muted,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Swatches extends StatelessWidget {
  const _Swatches({required this.colors});

  final GawaColors colors;

  static const List<List<dynamic>> _swatches = [
    ['Cobalt', Color(0xFF2F6BFF), Colors.white],
    ['Navy', Color(0xFF0B1631), Colors.white],
    ['Ice', Color(0xFFEAF2FF), Color(0xFF12203F)],
    ['Coral', Color(0xFFFF8066), Colors.white],
    ['Paid', Color(0xFF16845B), Colors.white],
  ];

  @override
  Widget build(BuildContext context) {
    // 3-column grid (mobile `.swatches`).
    return GridView.count(
      crossAxisCount: 3,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1, // height fixed below via fixed 72 look is approximate
      children: [
        for (final s in _swatches)
          Container(
            height: 72,
            padding: const EdgeInsets.all(10),
            alignment: Alignment.bottomLeft,
            decoration: BoxDecoration(
              color: s[1] as Color,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              s[0] as String,
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 9,
                fontWeight: FontWeight.w800,
                color: s[2] as Color,
              ),
            ),
          ),
      ],
    );
  }
}

class _TokenLines extends StatelessWidget {
  const _TokenLines({required this.colors});

  final GawaColors colors;

  static const List<List<String>> _lines = [
    ['Type', 'Manrope-inspired geometric sans · 12 / 14 / 16 / 20 / 32 / 48'],
    ['Space', '8pt grid · 8 / 16 / 24 / 32 / 48'],
    ['Radius', '12 controls · 20 cards · 28 hero'],
    ['Motion', '180–420ms · cubic premium springs · stagger 40ms'],
  ];

  @override
  Widget build(BuildContext context) {
    final c = colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final line in _lines)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 11,
                  color: c.muted,
                ),
                children: [
                  WidgetSpan(
                    child: SizedBox(
                      width: 58,
                      child: Text(
                        line[0],
                        style: TextStyle(
                          fontFamily: kFontFamily,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: c.ink,
                        ),
                      ),
                    ),
                  ),
                  TextSpan(text: line[1]),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
