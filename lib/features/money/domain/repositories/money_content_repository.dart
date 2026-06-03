import '../entities/money_screen_content.dart';

abstract class MoneyContentRepository {
  Future<MoneyScreenContent> getMoneyScreenContent();
}
