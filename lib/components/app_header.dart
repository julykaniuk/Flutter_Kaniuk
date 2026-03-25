import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  final Color backgroundColor;

  const AppHeader({super.key, this.backgroundColor = const Color(0xBF775D68)});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 92,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.symmetric(horizontal: 44),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Image.asset(
            'assets/images/logo.png',
            height: 74,
            fit: BoxFit.contain,
          ),
          const Spacer(),
          _navItem("Menu"),
          const SizedBox(width: 78),
          _navItem("Mythology"),
          const SizedBox(width: 65),
          _navItem("Profile"),
        ],
      ),
    );
  }

  static Widget _navItem(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: "Mirza",
        fontSize: 36,
        color: Color(0xFF1A0C19),
      ),
    );
  }
}
