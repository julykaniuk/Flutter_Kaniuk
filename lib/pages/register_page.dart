import 'package:flutter/material.dart';
import '../components/text_field.dart';
import '../components/mobile_bottom_nav.dart';
class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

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
                  child: SizedBox(
                    height: double.infinity,
                    child: Image.asset(
                      'assets/images/backroundLogIn.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Container(
                    color: const Color(0xFFFADCD4),
                    child: Center(
                      child: SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 575),
                          child: const _RegisterForm(isMobile: false),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: _RegisterForm(isMobile: isMobile),
            ),
          );
        },
      ),
    );
  }
}

class _RegisterForm extends StatelessWidget {
  final bool isMobile;

  const _RegisterForm({required this.isMobile});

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
              width: 180,
              height: 53,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 32),
        ],

        Text(
          'Create account',
          style: TextStyle(
            fontSize: isMobile ? 36 : 64,
            fontFamily: "Mirza",
            height: isMobile ? 1.1 : 0.5,
            color: const Color(0xFF1A0C19),
          ),
        ),

        SizedBox(height: isMobile ? 8 : 14),

         Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/login');
              },
              child: RichText(
                text: TextSpan(
                  text: "Already have an account? ",
                  style: TextStyle(
                    fontFamily: "Alice",
                    color: const Color(0xFF1A0C19),
                    fontSize: isMobile ? 24 : 36,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: "Login",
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
        SizedBox(height: isMobile ? 25 : 45),

        const CustomTextField(labelText: "Username"),
        SizedBox(height: isMobile ? 25 : 30),

        const CustomTextField(labelText: "Email address"),
        SizedBox(height: isMobile ? 25 : 30),

        const CustomTextField(labelText: "Password", isObscure: true),
        SizedBox(height: isMobile ? 25 : 30),

        const CustomTextField(labelText: "Confirm Password", isObscure: true),
        SizedBox(height: isMobile ? 55 : 47),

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
                borderRadius: BorderRadius.circular(isMobile ? 54 : 54),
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
      ],
    );
  }
}
