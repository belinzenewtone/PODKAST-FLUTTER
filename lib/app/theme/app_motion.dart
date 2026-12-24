import 'package:material_ui/material_ui.dart';

/// Shared durations and curves for player, panel, sheet, and expand motion.
abstract final class AppMotion {
  static const Duration open = Duration(milliseconds: 360);
  static const Duration close = Duration(milliseconds: 260);
  static const Duration expand = Duration(milliseconds: 300);
  static const Duration morph = Duration(milliseconds: 280);
  static const Duration fade = Duration(milliseconds: 180);
  static const Duration sheetOpen = Duration(milliseconds: 320);

  /// Confident arrival: fast start, long settle.
  /// Also used for time-based dismissals so close starts moving immediately.
  static const Curve enter = Cubic(0.16, 1.0, 0.3, 1.0);

  /// Reverse-curve pairing for [CurvedAnimation] and [AnimatedSwitcher].
  /// Applied to a 1→0 parent, this leaves at once instead of hanging open.
  static const Curve exit = Curves.easeInCubic;

  /// Time-based spatial motion. Open and close both ease out so neither
  /// sits still at the start of the animation.
  static const Curve move = enter;

  static bool reduce(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);

  static Duration maybe(BuildContext context, Duration duration) =>
      reduce(context) ? Duration.zero : duration;
}

/// Fade-through page transition used on desktop and Android.
class EditorialPageTransitionsBuilder extends PageTransitionsBuilder {
  const EditorialPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (AppMotion.reduce(context)) return child;
    final fade = CurvedAnimation(
      parent: animation,
      curve: AppMotion.enter,
      reverseCurve: AppMotion.exit,
    );
    return FadeTransition(
      opacity: fade,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.018),
          end: Offset.zero,
        ).animate(fade),
        child: child,
      ),
    );
  }
}

/// Clips and eases a child's height when its content grows or shrinks.
class SmoothSize extends StatelessWidget {
  const SmoothSize({
    super.key,
    required this.child,
    this.alignment = Alignment.topCenter,
  });

  final Widget child;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: AppMotion.maybe(context, AppMotion.expand),
      curve: AppMotion.move,
      alignment: alignment,
      clipBehavior: Clip.hardEdge,
      child: child,
    );
  }
}

/// Description expand that keeps the full text laid out and eases the clip
/// height, so max-lines reflow cannot hitch the animation.
class ExpandingCopy extends StatefulWidget {
  const ExpandingCopy({
    super.key,
    required this.text,
    required this.expanded,
    this.collapsedLines = 3,
    this.style,
    this.textAlign = TextAlign.start,
  });

  final String text;
  final bool expanded;
  final int collapsedLines;
  final TextStyle? style;
  final TextAlign textAlign;

  @override
  State<ExpandingCopy> createState() => _ExpandingCopyState();
}

class _ExpandingCopyState extends State<ExpandingCopy>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final CurvedAnimation _curve;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: AppMotion.expand,
      value: widget.expanded ? 1 : 0,
    );
    _curve = CurvedAnimation(
      parent: _ctrl,
      curve: AppMotion.enter,
      reverseCurve: AppMotion.exit,
    );
  }

  @override
  void didUpdateWidget(covariant ExpandingCopy oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.expanded == oldWidget.expanded) return;
    if (AppMotion.reduce(context)) {
      _ctrl.value = widget.expanded ? 1 : 0;
      return;
    }
    if (widget.expanded) {
      _ctrl.forward();
    } else {
      _ctrl.reverse();
    }
  }

  @override
  void dispose() {
    _curve.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  double _measure(double width, int? maxLines) {
    final painter = TextPainter(
      text: TextSpan(text: widget.text, style: widget.style),
      maxLines: maxLines,
      textAlign: widget.textAlign,
      textDirection: Directionality.of(context),
      ellipsis: maxLines == null ? null : '…',
    )..layout(maxWidth: width);
    final height = painter.height;
    painter.dispose();
    return height;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final collapsed = _measure(width, widget.collapsedLines);
        final expanded = _measure(width, null);
        return AnimatedBuilder(
          animation: _curve,
          builder: (context, child) {
            final t = _curve.value.clamp(0.0, 1.0);
            final height = collapsed + (expanded - collapsed) * t;
            final showEllipsis = t < 0.02;
            return ClipRect(
              child: SizedBox(
                height: height,
                width: width,
                child: showEllipsis
                    ? Text(
                        widget.text,
                        maxLines: widget.collapsedLines,
                        overflow: TextOverflow.ellipsis,
                        textAlign: widget.textAlign,
                        style: widget.style,
                      )
                    : child,
              ),
            );
          },
          child: Text(
            widget.text,
            textAlign: widget.textAlign,
            style: widget.style,
          ),
        );
      },
    );
  }
}
