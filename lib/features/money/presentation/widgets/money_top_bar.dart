import 'package:flutter/material.dart';

class MoneyTopBar extends StatelessWidget {
  const MoneyTopBar({
    super.key,
    required this.showSettings,
  });

  final bool showSettings;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _CircleButton(icon: Icons.arrow_back_ios_new_rounded),
          AnimatedOpacity(
            opacity: showSettings ? 1 : 0,
            duration: const Duration(milliseconds: 250),
            child: const _CircleButton(icon: Icons.settings_rounded),
          ),
        ],
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: const Color(0x33000000),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0x33FFFFFF)),
      ),
      child: Icon(
        icon,
        size: 18,
        color: Colors.white70,
      ),
    );
  }
}
