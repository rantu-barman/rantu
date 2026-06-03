import 'package:flutter/widgets.dart';

import 'app.dart';
import 'features/money/data/repositories/local_money_content_repository.dart';
import 'features/money/domain/usecases/get_money_content_usecase.dart';

void main() {
  final repository = LocalMoneyContentRepository();
  final useCase = GetMoneyContentUseCase(repository);
  runApp(BlinkitMoneyApp(getMoneyContentUseCase: useCase));
}

/*
import 'package:flutter/material.dart';

import 'app.dart';
import 'features/money/data/repositories/local_money_content_repository.dart';
import 'features/money/domain/usecases/get_money_content_usecase.dart';

void main() {
  final repository = LocalMoneyContentRepository();
  final useCase = GetMoneyContentUseCase(repository);
  runApp(BlinkitMoneyApp(getMoneyContentUseCase: useCase));
}
import 'dart:math' as math;

import 'package:flutter/material.dart';

double lerpDouble(num a, num b, double t) => a + ((b - a) * t);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlinkitMoneyScreen(),
    );
  }
}

class BlinkitMoneyScreen extends StatefulWidget {
  const BlinkitMoneyScreen({super.key});

  @override
  State<BlinkitMoneyScreen> createState() => _BlinkitMoneyScreenState();
}

class _BlinkitMoneyScreenState extends State<BlinkitMoneyScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  final List<Color> _confettiColors = const [
    Color(0xFF38D56A),
    Color(0xFFFFD400),
    Color(0xFF2FA8FF),
    Color(0xFFFF3C8E),
    Color(0xFF1ED2D6),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 8000),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _segmentProgress(double t, double start, double end) {
    if (t <= start) return 0;
    if (t >= end) return 1;
    return (t - start) / (end - start);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = _controller.value;
          final iconEntry = Curves.easeOutBack.transform(
            _segmentProgress(t, 0.0, 0.24),
          );
          final titleReveal = Curves.easeOutBack.transform(
            _segmentProgress(t, 0.36, 0.54),
          );
          final cardsPush = Curves.easeOut.transform(
            _segmentProgress(t, 0.56, 0.88),
          );
          final finalLift = Curves.easeOut.transform(
            _segmentProgress(t, 0.86, 1.0),
          );
          final bottomReveal = Curves.easeOut.transform(
            _segmentProgress(t, 0.86, 1.0),
          );
          final stageOneConfetti = Curves.easeOut.transform(
            _segmentProgress(t, 0.24, 0.36),
          );
          final stageTwoConfetti = Curves.easeInOut.transform(
            _segmentProgress(t, 0.36, 0.52),
          );

          return LayoutBuilder(
            builder: (context, constraints) {
              final h = constraints.maxHeight;
              final w = constraints.maxWidth;

              final sharedUpwardShift = lerpDouble(0, h * 0.028, cardsPush) +
                  lerpDouble(0, h * 0.01, finalLift);

              return Stack(
                children: [
                  const _BlinkitBackground(),
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _ConfettiPainter(
                        colors: _confettiColors,
                        stageOneProgress: stageOneConfetti,
                        stageTwoProgress: stageTwoConfetti,
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          _TopBar(
                            showSettings: bottomReveal > 0.98,
                          ),
                          Expanded(
                            child: LayoutBuilder(
                              builder: (context, area) {
                                final areaH = area.maxHeight;
                                final iconSize = lerpDouble(78, 120, iconEntry);

                                final iconStartY = areaH * 0.10;
                                final iconCenterY = areaH * 0.24;
                                final iconAfterTitleY = areaH * 0.05;
                                final iconAfterCardsY = areaH * 0.02;
                                final iconYRaw = lerpDouble(
                                  lerpDouble(
                                      iconStartY, iconCenterY, iconEntry),
                                  lerpDouble(
                                    iconCenterY,
                                    iconAfterTitleY,
                                    titleReveal,
                                  ),
                                  titleReveal,
                                );
                                final iconFinalYRaw = lerpDouble(
                                  iconYRaw,
                                  iconAfterCardsY,
                                  cardsPush,
                                );
                                final iconFinalY =
                                    math.max(iconFinalYRaw, areaH * 0.012);

                                final titleTop =
                                    iconFinalY + iconSize + (14 * titleReveal);
                                final titleSlotHeight = areaH * 0.20;
                                final titleToCardsGap =
                                    lerpDouble(12, 34, cardsPush);
                                final cardsTop = titleTop +
                                    (titleSlotHeight * titleReveal) +
                                    titleToCardsGap;

                                return Transform.translate(
                                  offset: Offset(0, -sharedUpwardShift),
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Positioned(
                                        top: iconFinalY,
                                        left: 0,
                                        right: 0,
                                        child: Image.asset(
                                          'assets/images/rupee_icon.png',
                                          width: iconSize,
                                          height: iconSize,
                                        ),
                                      ),
                                      Positioned(
                                        top: titleTop,
                                        left: 0,
                                        right: 0,
                                        child: ClipRect(
                                          child: Align(
                                            alignment: Alignment.topCenter,
                                            heightFactor:
                                                titleReveal.clamp(0.0, 1.0),
                                            child: Opacity(
                                              opacity: titleReveal.clamp(0, 1),
                                              child: Transform.scale(
                                                scale:
                                                    0.85 + (0.15 * titleReveal),
                                                child: Transform.translate(
                                                  offset: Offset(
                                                    0,
                                                    16 * (1 - titleReveal),
                                                  ),
                                                  child: const _TitleBlock(),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: cardsTop,
                                        left: 0,
                                        right: 0,
                                        child: _FeatureCards(
                                          cardOne: _segmentProgress(
                                            t,
                                            0.50,
                                            0.62,
                                          ),
                                          cardTwo: _segmentProgress(
                                            t,
                                            0.62,
                                            0.74,
                                          ),
                                          cardThree: _segmentProgress(
                                            t,
                                            0.74,
                                            0.86,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          ClipRect(
                            child: Align(
                              alignment: Alignment.topCenter,
                              heightFactor: bottomReveal.clamp(0.0, 1.0),
                              child: Opacity(
                                opacity: bottomReveal.clamp(0.0, 1.0),
                                child: Transform.translate(
                                  offset: Offset(0, 14 * (1 - bottomReveal)),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        width: w,
                                        child: ElevatedButton(
                                          onPressed: () {},
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                const Color(0xFF3AA31E),
                                            foregroundColor: Colors.white,
                                            minimumSize:
                                                const Size.fromHeight(50),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            textStyle: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          child: const Text('Add Money'),
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Container(
                                        width: w,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 11,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF1B1D2A),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: const Row(
                                          children: [
                                            Icon(
                                              Icons.card_giftcard,
                                              color: Color(0xFFDBAF52),
                                              size: 22,
                                            ),
                                            SizedBox(width: 10),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    'Claim Gift Card',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      fontSize: 18,
                                                    ),
                                                  ),
                                                  SizedBox(height: 2),
                                                  Text(
                                                    'Enter gift card details to claim your gift card',
                                                    style: TextStyle(
                                                      color: Color(0xFF9EA1AA),
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(width: 4),
                                            Icon(
                                              Icons.chevron_right,
                                              color: Color(0xFF8C8F99),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 35),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.7,
                                        child: Text(
                                          'Enjoy seamless one tap payments',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              color: Colors.white.withValues(
                                                alpha: 0.58,
                                              ),
                                              fontSize: 35,
                                              fontWeight: FontWeight.w600,
                                              height: 1),
                                        ),
                                      ),
                                      const SizedBox(height: 30),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _BlinkitBackground extends StatelessWidget {
  const _BlinkitBackground();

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

class _TopBar extends StatelessWidget {
  const _TopBar({required this.showSettings});

  final bool showSettings;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _circleButton(Icons.arrow_back_ios_new_rounded),
          AnimatedOpacity(
            opacity: showSettings ? 1 : 0,
            duration: const Duration(milliseconds: 250),
            child: _circleButton(Icons.settings_rounded),
          ),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: const Color(0x33000000),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0x33FFFFFF)),
      ),
      child: Icon(
        icon,
        size: 18,
        color: Colors.white70,
      ),
    );
  }
}

class _TitleBlock extends StatelessWidget {
  const _TitleBlock();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          'blinkit',
          style: TextStyle(
            color: Colors.white,
            fontSize: 50,
            fontWeight: FontWeight.w700,
            height: 1,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'MONEY',
          style: TextStyle(
            color: Colors.white,
            fontSize: 68,
            letterSpacing: 2.5,
            fontWeight: FontWeight.w800,
            height: 1,
          ),
        ),
      ],
    );
  }
}

class _FeatureCards extends StatelessWidget {
  const _FeatureCards({
    required this.cardOne,
    required this.cardTwo,
    required this.cardThree,
  });

  final double cardOne;
  final double cardTwo;
  final double cardThree;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _AnimatedCard(
          progress: Curves.easeOut.transform(cardOne.clamp(0, 1)),
          icon: Icons.touch_app_rounded,
          title: 'Single tap payments',
          subtitle: 'Enjoy seamless payments without the wait\nfor OTPs',
        ),
        const SizedBox(height: 12),
        _AnimatedCard(
          progress: Curves.easeOut.transform(cardTwo.clamp(0, 1)),
          icon: Icons.wifi_tethering_rounded,
          title: 'Zero failures',
          subtitle: 'Zero payment failures ensure you\nnever miss an order',
        ),
        const SizedBox(height: 12),
        _AnimatedCard(
          progress: Curves.easeOut.transform(cardThree.clamp(0, 1)),
          icon: Icons.mobile_friendly_rounded,
          title: 'Real-time refunds',
          subtitle:
              'No need to wait for refunds. Blinkit\nMoney refunds are instant!',
        ),
      ],
    );
  }
}

class _AnimatedCard extends StatelessWidget {
  const _AnimatedCard({
    required this.progress,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final double progress;
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: progress,
      child: Transform.translate(
        offset: Offset(0, 28 * (1 - progress)),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF3A3A42).withValues(alpha: 0.86),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFF111220),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: const Color(0xFFFFD95E), size: 26),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Color(0xFFD6D7DC),
                        fontSize: 13,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter({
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
      final p1 = _sideBurstPosition(
        size,
        i,
        stageOneProgress,
        fromLeft: true,
      );
      _drawPiece(canvas, p1, i, opacity: stageOneOpacity);
      final p2 = _sideBurstPosition(
        size,
        i + 40,
        stageOneProgress,
        fromLeft: false,
      );
      _drawPiece(canvas, p2, i + 12, opacity: stageOneOpacity);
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
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) {
    return oldDelegate.stageOneProgress != stageOneProgress ||
        oldDelegate.stageTwoProgress != stageTwoProgress;
  }
}
*/
