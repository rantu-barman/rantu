import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'money_feature_card.dart';
import 'money_footer_content.dart';

class MoneyScreenContent extends Equatable {
  const MoneyScreenContent({
    required this.featureCards,
    required this.footerContent,
    required this.confettiColors,
  });

  final List<MoneyFeatureCard> featureCards;
  final MoneyFooterContent footerContent;
  final List<Color> confettiColors;

  @override
  List<Object> get props => [featureCards, footerContent, confettiColors];
}
