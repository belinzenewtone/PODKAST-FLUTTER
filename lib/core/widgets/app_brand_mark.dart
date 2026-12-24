import 'package:material_ui/material_ui.dart';

/// Editorial PODKAST 'P' acoustic monogram matching the KMP v1.1.1 design system.
class AppBrandMark extends StatelessWidget {
  const AppBrandMark({super.key, this.size = 32, this.cornerRadius});

  final double size;
  final double? cornerRadius;

  @override
  Widget build(BuildContext context) {
    final radius = cornerRadius ?? size * 0.28;
    final ringColor = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.08);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: ringColor, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: CustomPaint(
        size: Size.square(size),
        painter: const _AppBrandMarkPainter(),
      ),
    );
  }
}

class _AppBrandMarkPainter extends CustomPainter {
  const _AppBrandMarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    final k = s / 108.0;

    // Charcoal espresso base
    canvas.drawRect(
      Offset.zero & Size.square(s),
      Paint()..color = const Color(0xFF181714),
    );
    // Warm vinyl disc
    canvas.drawCircle(
      Offset(54 * k, 54 * k),
      40 * k,
      Paint()..color = const Color(0xFF241B17),
    );
    // Cream 'P' stem
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(36 * k, 29 * k, 11 * k, 50 * k),
        Radius.circular(4 * k),
      ),
      Paint()..color = const Color(0xFFF5F2EC),
    );
    // Vermilion 'P' resonant bowl
    final bowl = Path()
      ..moveTo(47 * k, 29 * k)
      ..lineTo(55 * k, 29 * k)
      ..cubicTo(65.5 * k, 29 * k, 73 * k, 36.2 * k, 73 * k, 46 * k)
      ..cubicTo(73 * k, 55.8 * k, 65.5 * k, 63 * k, 55 * k, 63 * k)
      ..lineTo(47 * k, 63 * k)
      ..lineTo(47 * k, 53.5 * k)
      ..lineTo(54.5 * k, 53.5 * k)
      ..cubicTo(59.5 * k, 53.5 * k, 63 * k, 50.3 * k, 63 * k, 46 * k)
      ..cubicTo(63 * k, 41.7 * k, 59.5 * k, 38.5 * k, 54.5 * k, 38.5 * k)
      ..lineTo(47 * k, 38.5 * k)
      ..close();
    canvas.drawPath(bowl, Paint()..color = const Color(0xFFF0693E));

    // Inner acoustic core dot
    canvas.drawCircle(
      Offset(54 * k, 46 * k),
      4.2 * k,
      Paint()..color = const Color(0xFFF5F2EC),
    );

    // Outer broadcast wave arc
    final wave = Path()
      ..moveTo(62 * k, 70.5 * k)
      ..cubicTo(69.5 * k, 67.5 * k, 75.5 * k, 61 * k, 78 * k, 53 * k);
    canvas.drawPath(
      wave,
      Paint()
        ..color = const Color(0xFFF0693E)
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 3.8 * k,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
