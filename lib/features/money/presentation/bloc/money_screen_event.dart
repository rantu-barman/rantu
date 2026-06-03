part of 'money_screen_bloc.dart';

abstract class MoneyScreenEvent extends Equatable {
  const MoneyScreenEvent();

  @override
  List<Object?> get props => [];
}

class MoneyScreenStarted extends MoneyScreenEvent {
  const MoneyScreenStarted();
}
