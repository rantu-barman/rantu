part of 'money_screen_bloc.dart';

enum MoneyScreenStatus { initial, ready }

class MoneyScreenState extends Equatable {
  const MoneyScreenState({
    required this.status,
    required this.content,
  });

  const MoneyScreenState.initial()
      : status = MoneyScreenStatus.initial,
        content = null;

  final MoneyScreenStatus status;
  final MoneyScreenContent? content;

  MoneyScreenState copyWith({
    MoneyScreenStatus? status,
    MoneyScreenContent? content,
  }) {
    return MoneyScreenState(
      status: status ?? this.status,
      content: content ?? this.content,
    );
  }

  @override
  List<Object?> get props => [status, content];
}
