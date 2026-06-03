import 'package:flutter/material.dart';

import '../../domain/entities/money_feature_card.dart';
import '../mappers/icon_mapper.dart';

class MoneyFeatureCards extends StatelessWidget {
  const MoneyFeatureCards({
    super.key,
    required this.featureCards,
    required this.cardOne,
    required this.cardTwo,
    required this.cardThree,
  });

  final List<MoneyFeatureCard> featureCards;
  final double cardOne;
  final double cardTwo;
  final double cardThree;

  @override
  Widget build(BuildContext context) {
    if (featureCards.length < 3) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        _AnimatedCard(
          progress: Curves.easeOut.transform(cardOne.clamp(0, 1)),
          icon: moneyFeatureIconFromKey(featureCards[0].iconKey),
          title: featureCards[0].title,
          subtitle: featureCards[0].subtitle,
        ),
        const SizedBox(height: 12),
        _AnimatedCard(
          progress: Curves.easeOut.transform(cardTwo.clamp(0, 1)),
          icon: moneyFeatureIconFromKey(featureCards[1].iconKey),
          title: featureCards[1].title,
          subtitle: featureCards[1].subtitle,
        ),
        const SizedBox(height: 12),
        _AnimatedCard(
          progress: Curves.easeOut.transform(cardThree.clamp(0, 1)),
          icon: moneyFeatureIconFromKey(featureCards[2].iconKey),
          title: featureCards[2].title,
          subtitle: featureCards[2].subtitle,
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
