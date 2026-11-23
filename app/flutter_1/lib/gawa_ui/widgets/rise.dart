import 'package:flutter/material.dart';

/// Entrance animation ported from `.animate>*`:
/// `rise .45s both cubic-bezier(.2,.7,.2,1)` — fade in while translating up 10px.
/// Children 2–4 are staggered by 40ms steps (`:nth-child(2/3/4)`); later
/// children have no delay, as in the CSS.
///
/// Timing is a close approximation of the CSS keyframe, not a frame-exact port.
class Rise extends StatefulWidget {
  const Rise({super.key, required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  State<Rise> createState() => _RiseState();
}

class _RiseState extends State<Rise> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 450),
  );
  late final Animation<double> _curved = CurvedAnimation(
    parent: _controller,
    curve: const Cubic(0.2, 0.7, 0.2, 1),
  );

  @override
  void initState() {
    super.initState();
    final delayMs = widget.index <= 3 ? widget.index * 40 : 0;
    if (delayMs == 0) {
      _controller.forward();
    } else {
      Future.delayed(Duration(milliseconds: delayMs), () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _curved,
      builder: (context, child) {
        final t = _curved.value;
        return Opacity(
          opacity: t.clamp(0, 1),
          child: Transform.translate(
            offset: Offset(0, 10 * (1 - t)),
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Wraps each element of [children] in a staggered [Rise]. Use for a page's
/// top-level sections (the CSS applied `.animate` to the page container and
/// staggered its direct children).
List<Widget> riseAll(List<Widget> children) => [
      for (var i = 0; i < children.length; i++)
        Rise(index: i, child: children[i]),
    ];
