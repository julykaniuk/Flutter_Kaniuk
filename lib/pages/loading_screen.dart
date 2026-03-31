import 'package:flutter/material.dart';
import '../pages/login_page.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToLogin();
  }

  Future<void> _navigateToLogin() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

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
