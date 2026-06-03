import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/math_utils.dart';
import '../../domain/entities/money_screen_content.dart';
import '../bloc/money_screen_bloc.dart';
import '../widgets/money_background.dart';
import '../widgets/money_bottom_actions.dart';
import '../widgets/money_confetti_painter.dart';
import '../widgets/money_feature_cards.dart';
import '../widgets/money_title_block.dart';
import '../widgets/money_top_bar.dart';

class MoneyScreen extends StatefulWidget {
  const MoneyScreen({super.key});

  @override
  State<MoneyScreen> createState() => _MoneyScreenState();
}

class _MoneyScreenState extends State<MoneyScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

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
    return BlocBuilder<MoneyScreenBloc, MoneyScreenState>(
      builder: (context, state) {
        final content = state.content;
        if (content == null) {
          return const Scaffold(
            body: ColoredBox(color: Color(0xFF111220)),
          );
        }

        return Scaffold(
          body: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final t = _controller.value;
              final iconEntry =
                  Curves.easeOutBack.transform(_segmentProgress(t, 0.0, 0.24));
              final titleReveal =
                  Curves.easeOutBack.transform(_segmentProgress(t, 0.36, 0.54));
              final cardsPush =
                  Curves.easeOut.transform(_segmentProgress(t, 0.56, 0.88));
              final finalLift =
                  Curves.easeOut.transform(_segmentProgress(t, 0.86, 1.0));
              final bottomReveal =
                  Curves.easeOut.transform(_segmentProgress(t, 0.86, 1.0));
              final stageOneConfetti =
                  Curves.easeOut.transform(_segmentProgress(t, 0.24, 0.36));
              final stageTwoConfetti =
                  Curves.easeInOut.transform(_segmentProgress(t, 0.36, 0.52));

              return LayoutBuilder(
                builder: (context, constraints) {
                  final h = constraints.maxHeight;

                  final sharedUpwardShift =
                      lerpDouble(0, h * 0.028, cardsPush) +
                          lerpDouble(0, h * 0.01, finalLift);

                  return Stack(
                    children: [
                      const MoneyBackground(),
                      Positioned.fill(
                        child: CustomPaint(
                          painter: MoneyConfettiPainter(
                            colors: content.confettiColors,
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
                              MoneyTopBar(showSettings: bottomReveal > 0.98),
                              Expanded(
                                child: _AnimatedMoneyContent(
                                  iconEntry: iconEntry,
                                  titleReveal: titleReveal,
                                  cardsPush: cardsPush,
                                  sharedUpwardShift: sharedUpwardShift,
                                  content: content,
                                  segmentProgress: _segmentProgress,
                                  timelineValue: t,
                                ),
                              ),
                              MoneyBottomActions(
                                bottomReveal: bottomReveal,
                                footerContent: content.footerContent,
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
      },
    );
  }
}

class _AnimatedMoneyContent extends StatelessWidget {
  const _AnimatedMoneyContent({
    required this.iconEntry,
    required this.titleReveal,
    required this.cardsPush,
    required this.sharedUpwardShift,
    required this.content,
    required this.segmentProgress,
    required this.timelineValue,
  });

  final double iconEntry;
  final double titleReveal;
  final double cardsPush;
  final double sharedUpwardShift;
  final MoneyScreenContent content;
  final double Function(double, double, double) segmentProgress;
  final double timelineValue;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, area) {
        final areaH = area.maxHeight;
        final iconSize = lerpDouble(78, 120, iconEntry);

        final iconStartY = areaH * 0.10;
        final iconCenterY = areaH * 0.24;
        final iconAfterTitleY = areaH * 0.05;
        final iconAfterCardsY = areaH * 0.02;

        final iconYRaw = lerpDouble(
          lerpDouble(iconStartY, iconCenterY, iconEntry),
          lerpDouble(iconCenterY, iconAfterTitleY, titleReveal),
          titleReveal,
        );
        final iconFinalYRaw = lerpDouble(iconYRaw, iconAfterCardsY, cardsPush);
        final iconFinalY = math.max(iconFinalYRaw, areaH * 0.012);

        final titleTop = iconFinalY + iconSize + (14 * titleReveal);
        final titleSlotHeight = areaH * 0.20;
        final titleToCardsGap = lerpDouble(12, 34, cardsPush);
        final cardsTop =
            titleTop + (titleSlotHeight * titleReveal) + titleToCardsGap;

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
                    heightFactor: titleReveal.clamp(0.0, 1.0),
                    child: Opacity(
                      opacity: titleReveal.clamp(0, 1),
                      child: Transform.scale(
                        scale: 0.85 + (0.15 * titleReveal),
                        child: Transform.translate(
                          offset: Offset(0, 16 * (1 - titleReveal)),
                          child: const MoneyTitleBlock(),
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
                child: MoneyFeatureCards(
                  featureCards: content.featureCards,
                  cardOne: segmentProgress(timelineValue, 0.50, 0.62),
                  cardTwo: segmentProgress(timelineValue, 0.62, 0.74),
                  cardThree: segmentProgress(timelineValue, 0.74, 0.86),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
