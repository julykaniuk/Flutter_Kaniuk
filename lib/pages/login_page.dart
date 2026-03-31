import 'package:flutter/material.dart';
import '../components/text_field.dart';
import 'dart:io';
import '../components/mobile_bottom_nav.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFADCD4),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool isDesktop = constraints.maxWidth >= 900;
          final bool isMobile = constraints.maxWidth < 600;

          if (isDesktop) {
            return Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    color: const Color(0xFFF3DBD3),
                    child: Center(
                      child: SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 575),
                          child: const _LoginForm(isMobile: false),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: SizedBox(
                    height: double.infinity,
                    child: Image.asset(
                      'assets/images/backroundLogIn.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            );
          }

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: _LoginForm(isMobile: isMobile),
            ),
          );
        },
      ),
    );
  }
}

class _LoginForm extends StatelessWidget {
  final bool isMobile;

  const _LoginForm({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isMobile) ...[
          const SizedBox(height: 24),
          Center(
            child: Image.asset(
              'assets/images/Logo.png',
              width: 179,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 32),
        ],

        Text(
          'Hello! Welcome back',
          style: TextStyle(
            fontSize: isMobile ? 36 : 64,
            height: isMobile ? 1.1 : 0.05,
            fontFamily: "Mirza",
            color: const Color(0xFF1A0C19),
          ),
        ),

        SizedBox(height: isMobile ? 8 : 14),

        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/register');
              },
              child: RichText(
                text: TextSpan(
                  text: "Don't have an account? ",
                  style: TextStyle(
                    fontFamily: "Alice",
                    color: const Color(0xFF1A0C19),
                    fontSize: isMobile ? 24 : 36,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: "Create",
                      style: TextStyle(
                        fontFamily: "Alice",
                        color: const Color(0xFF6D3C52),
                        fontSize: isMobile ? 24 : 36,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: isMobile ? 50 : 54),

        const CustomTextField(labelText: "Username"),
        SizedBox(height: isMobile ? 25 : 30),
        const CustomTextField(labelText: "Password", isObscure: true),

        SizedBox(height: isMobile ? 15 : 20),

        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              overlayColor: Colors.transparent,
            ),
            child: Text(
              "Reset Password",
              style: TextStyle(
                fontSize: isMobile ? 16 : 24,
                fontFamily: "Alice",
                color: const Color(0xFF6D3C52),
              ),
            ),
          ),
        ),

        SizedBox(height: isMobile ? 29 : 20),

        SizedBox(
          width: double.infinity,
          height: isMobile ? 32 : 59,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const MobileNavigationPage(),
                ),
                (Route<dynamic> route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: const Color(0xFF6D3C52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: Text(
              "Log in",
              style: TextStyle(
                fontSize: isMobile ? 16 : 24,
                fontFamily: "Alice",
                color: const Color(0xFFFADCD4),
              ),
            ),
          ),
        ),

        SizedBox(height: isMobile ? 36 : 16),

        Row(
          children: [
            Expanded(
              child: Container(height: 1, color: const Color(0xFF6D3C52)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Text(
                "or",
                style: TextStyle(
                  fontSize: isMobile ? 18 : 26,
                  fontFamily: "Alice",
                  color: const Color(0xFF6D3C52),
                ),
              ),
            ),
            Expanded(
              child: Container(height: 1, color: const Color(0xFF6D3C52)),
            ),
          ],
        ),

        SizedBox(height: isMobile ? 21 : 41),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SocialButton(
              imagePath: 'assets/images/googleIcon.png',
              onTap: () {},
              isMobile: isMobile,
            ),
            SizedBox(width: isMobile ? 70 : 70),
            SocialButton(
              imagePath: 'assets/images/facebookIcon.png',
              onTap: () {},
              isMobile: isMobile,
            ),
            SizedBox(width: isMobile ? 70 : 70),
            SocialButton(
              imagePath: 'assets/images/appleIcon.png',
              onTap: () {},
              isMobile: isMobile,
            ),
          ],
        ),
      ],
    );
  }
}

class SocialButton extends StatefulWidget {
  final String imagePath;
  final VoidCallback onTap;
  final bool isMobile;

  const SocialButton({
    super.key,
    required this.imagePath,
    required this.onTap,
    required this.isMobile,
  });

  @override
  State<SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<SocialButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    final double size = widget.isMobile ? 60 : 80;
    final double iconSize = widget.isMobile ? 30 : 48;

    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: isHovered
                ? const Color(0xFF6D3C52)
                : const Color(0xFFF8F5F4),
            borderRadius: BorderRadius.circular(widget.isMobile ? 20 : 20),
          ),
          child: Center(
            child: Image.asset(
              widget.imagePath,
              width: iconSize,
              height: iconSize,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
