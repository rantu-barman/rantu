import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/money/domain/usecases/get_money_content_usecase.dart';
import 'features/money/presentation/bloc/money_screen_bloc.dart';
import 'features/money/presentation/pages/money_screen.dart';

class BlinkitMoneyApp extends StatelessWidget {
  const BlinkitMoneyApp({
    super.key,
    required this.getMoneyContentUseCase,
  });

  final GetMoneyContentUseCase getMoneyContentUseCase;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MoneyScreenBloc(getMoneyContentUseCase)
        ..add(const MoneyScreenStarted()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF111220),
        ),
        home: const MoneyScreen(),
      ),
    );
  }
}
