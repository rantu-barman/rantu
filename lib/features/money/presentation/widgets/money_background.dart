import 'dart:math' as math;

import 'package:flutter/material.dart';

class MoneyBackground extends StatelessWidget {
  const MoneyBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF2F2B13),
            Color(0xFF151620),
            Color(0xFF111220),
          ],
        ),
      ),
      child: CustomPaint(
        painter: _TopDotPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _TopDotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 16.0;
    final maxY = size.height * 0.23;

    for (double y = 0; y < maxY; y += spacing) {
      final fade = (1 - (y / maxY)).clamp(0.0, 1.0);
      final dotPaint = Paint()
        ..color = const Color(0xFFFFD740).withValues(
          alpha: (0.65 * math.pow(fade, 1.4)).toDouble(),
        );

      for (double x = 0; x < size.width; x += spacing) {
        canvas.drawCircle(Offset(x, y), 1.2, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
