import 'package:equatable/equatable.dart';

class MoneyFeatureCard extends Equatable {
  const MoneyFeatureCard({
    required this.iconKey,
    required this.title,
    required this.subtitle,
  });

  final String iconKey;
  final String title;
  final String subtitle;

  @override
  List<Object> get props => [iconKey, title, subtitle];
}
