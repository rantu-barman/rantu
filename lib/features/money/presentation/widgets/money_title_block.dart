import 'package:flutter/material.dart';

class MoneyTitleBlock extends StatelessWidget {
  const MoneyTitleBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          'blinkit',
          style: TextStyle(
            color: Colors.white,
            fontSize: 50,
            fontWeight: FontWeight.w700,
            height: 1,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'MONEY',
          style: TextStyle(
            color: Colors.white,
            fontSize: 68,
            letterSpacing: 2.5,
            fontWeight: FontWeight.w800,
            height: 1,
          ),
        ),
      ],
    );
  }
}
