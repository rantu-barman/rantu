import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/utils/math_utils.dart';

class MoneyConfettiPainter extends CustomPainter {
  MoneyConfettiPainter({
    required this.colors,
    required this.stageOneProgress,
    required this.stageTwoProgress,
  });

  final List<Color> colors;
  final double stageOneProgress;
  final double stageTwoProgress;

  @override
  void paint(Canvas canvas, Size size) {
    if (stageOneProgress <= 0 && stageTwoProgress <= 0) {
      return;
    }

    for (int i = 0; i < 98; i++) {
      final stageOneOpacity = (1 - stageOneProgress).clamp(0.0, 1.0);
      final leftPiece = _sideBurstPosition(
        size,
        i,
        stageOneProgress,
        fromLeft: true,
      );
      _drawPiece(canvas, leftPiece, i, opacity: stageOneOpacity);

      final rightPiece = _sideBurstPosition(
        size,
        i + 40,
        stageOneProgress,
        fromLeft: false,
      );
      _drawPiece(canvas, rightPiece, i + 12, opacity: stageOneOpacity);
    }

    for (int i = 0; i < 40; i++) {
      final distribution = i / 39;
      final seed = ((i * 17) % 23) / 22;
      final xFrom = lerpDouble(24, size.width - 24, distribution);
      final xTo = lerpDouble(
        18,
        size.width - 18,
        ((distribution * 0.84) + ((i % 5) * 0.03)).clamp(0.0, 1.0),
      );
      final yFrom = lerpDouble(-140, -22, seed);
      final yTo = size.height * lerpDouble(0.34, 0.62, ((i * 11) % 19) / 18);

      final p = _confettiPosition(
        size,
        i + 25,
        stageTwoProgress,
        from: Offset(xFrom, yFrom),
        to: Offset(xTo, yTo),
        spread: (distribution * math.pi * 2) + 0.5,
      );
      final stageTwoOpacity =
          (1 - Curves.easeIn.transform(stageTwoProgress)).clamp(0.0, 1.0);
      _drawPiece(canvas, p, i + 8, opacity: stageTwoOpacity);
    }
  }

  Offset _confettiPosition(
    Size size,
    int seed,
    double progress, {
    required Offset from,
    required Offset to,
    required double spread,
    double spreadStrength = 1.0,
  }) {
    final wave = math.sin((seed * 0.73) + (progress * math.pi * 2));
    final spreadRadius = (40 + ((seed % 7) * 7)) * spreadStrength;
    final spreadX = math.cos(spread) * spreadRadius;
    final spreadY = math.sin(spread) * spreadRadius;

    final x = lerpDouble(from.dx, to.dx, progress) + (spreadX * progress);
    final y = lerpDouble(from.dy, to.dy, progress) -
        (spreadY * progress) +
        (wave * 5);
    return Offset(x, y);
  }

  Offset _sideBurstPosition(
    Size size,
    int seed,
    double progress, {
    required bool fromLeft,
  }) {
    final t = Curves.easeOut.transform(progress * 0.72);
    final spread = (seed % 50) / 49;
    final wobble = math.sin((seed * 0.41) + (t * 8));

    final angle = fromLeft
        ? lerpDouble(-1.28, -0.36, spread) + (((seed % 7) - 3) * 0.02)
        : lerpDouble(-2.78, -1.90, spread) + (((seed % 7) - 3) * 0.02);
    final speed = lerpDouble(
      size.height * 0.85,
      size.height * 1.45,
      ((seed * 13) % 37) / 36,
    );

    final holeX = fromLeft ? -48.0 : size.width + 48.0;
    final holeY = size.height * (0.50 + ((((seed * 11) % 9) - 4) * 0.01));

    final x = holeX + (math.cos(angle) * speed * t) + (wobble * 7 * t);
    final y = holeY + (math.sin(angle) * speed * t) - (32 * t * t);

    return Offset(x, y);
  }

  void _drawPiece(
    Canvas canvas,
    Offset center,
    int index, {
    required double opacity,
  }) {
    final paint = Paint()
      ..color = colors[index % colors.length].withValues(alpha: opacity);

    final rect = Rect.fromCenter(
      center: center,
      width: 8 + (index % 4),
      height: 4 + (index % 3),
    );

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate((index * 0.33) % math.pi);
    canvas.translate(-center.dx, -center.dy);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(2)),
      paint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant MoneyConfettiPainter oldDelegate) {
    return oldDelegate.stageOneProgress != stageOneProgress ||
        oldDelegate.stageTwoProgress != stageTwoProgress;
  }
}
