import 'package:flutter/material.dart';

import '../../domain/entities/money_feature_card.dart';
import '../../domain/entities/money_footer_content.dart';
import '../../domain/entities/money_screen_content.dart';
import '../../domain/repositories/money_content_repository.dart';

class LocalMoneyContentRepository implements MoneyContentRepository {
  @override
  Future<MoneyScreenContent> getMoneyScreenContent() async {
    return const MoneyScreenContent(
      featureCards: [
        MoneyFeatureCard(
          iconKey: 'single_tap',
          title: 'Single tap payments',
          subtitle: 'Enjoy seamless payments without the wait\nfor OTPs',
        ),
        MoneyFeatureCard(
          iconKey: 'zero_failures',
          title: 'Zero failures',
          subtitle: 'Zero payment failures ensure you\nnever miss an order',
        ),
        MoneyFeatureCard(
          iconKey: 'refunds',
          title: 'Real-time refunds',
          subtitle:
              'No need to wait for refunds. Blinkit\nMoney refunds are instant!',
        ),
      ],
      footerContent: MoneyFooterContent(
        ctaLabel: 'Add Money',
        giftTitle: 'Claim Gift Card',
        giftSubtitle: 'Enter gift card details to claim your gift card',
        helperText: 'Enjoy seamless one tap payments',
      ),
      confettiColors: [
        Color(0xFF38D56A),
        Color(0xFFFFD400),
        Color(0xFF2FA8FF),
        Color(0xFFFF3C8E),
        Color(0xFF1ED2D6),
      ],
    );
  }
}
