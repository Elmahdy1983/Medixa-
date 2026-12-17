import 'dart:math' as math;
import 'package:flutter/material.dart';

/// أيقونة "جاري التحميل": 8 شرط حوالين دايرة (زي التصميم)
class LoaderGlyph extends StatelessWidget {
  final double size;
  final Color color;

  const LoaderGlyph({super.key, this.size = 18, required this.color});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _LoaderPainter(color),
    );
  }
}

class _LoaderPainter extends CustomPainter {
  final Color color;
  const _LoaderPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final outer = size.width / 2 * .92;
    final inner = size.width / 2 * .45;

    for (var i = 0; i < 8; i++) {
      final angle = i * math.pi / 4;
      final direction = Offset(math.cos(angle), math.sin(angle));
      final paint = Paint()
        ..color = color.withOpacity(i.isEven ? 1 : .45)
        ..strokeWidth = size.width * .12
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(center + direction * inner, center + direction * outer, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _LoaderPainter oldDelegate) =>
      oldDelegate.color != color;
}