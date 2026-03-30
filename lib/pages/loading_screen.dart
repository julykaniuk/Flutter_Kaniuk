import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool isMobile = constraints.maxWidth < 600;

          final double logoWidth = isMobile ? 197 : 326;
          final double logoHeight = isMobile ? 46 : 74;

          return Container(
            width: double.infinity,
            height: double.infinity,
            color: const Color(0xFFFADCD4),
            child: Center(
              child: Image.asset(
                'assets/images/Logo.png',
                width: logoWidth,
                height: logoHeight,
                fit: BoxFit.contain,
                colorBlendMode: BlendMode.srcATop,
              ),
            ),
          );
        },
      ),
    );
  }
}
