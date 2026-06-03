import '../entities/money_screen_content.dart';
import '../repositories/money_content_repository.dart';

class GetMoneyContentUseCase {
  const GetMoneyContentUseCase(this.repository);

  final MoneyContentRepository repository;

  Future<MoneyScreenContent> call() {
    return repository.getMoneyScreenContent();
  }
}
