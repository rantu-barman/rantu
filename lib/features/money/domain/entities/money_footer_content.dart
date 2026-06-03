import 'package:equatable/equatable.dart';

class MoneyFooterContent extends Equatable {
  const MoneyFooterContent({
    required this.ctaLabel,
    required this.giftTitle,
    required this.giftSubtitle,
    required this.helperText,
  });

  final String ctaLabel;
  final String giftTitle;
  final String giftSubtitle;
  final String helperText;

  @override
  List<Object> get props => [ctaLabel, giftTitle, giftSubtitle, helperText];
}
