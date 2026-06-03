import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/money_screen_content.dart';
import '../../domain/usecases/get_money_content_usecase.dart';

part 'money_screen_event.dart';
part 'money_screen_state.dart';

class MoneyScreenBloc extends Bloc<MoneyScreenEvent, MoneyScreenState> {
  MoneyScreenBloc(this._getMoneyContentUseCase)
      : super(const MoneyScreenState.initial()) {
    on<MoneyScreenStarted>(_onStarted);
  }

  final GetMoneyContentUseCase _getMoneyContentUseCase;

  Future<void> _onStarted(
    MoneyScreenStarted event,
    Emitter<MoneyScreenState> emit,
  ) async {
    final content = await _getMoneyContentUseCase();
    emit(state.copyWith(status: MoneyScreenStatus.ready, content: content));
  }
}
