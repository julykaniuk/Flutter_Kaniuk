import 'package:flutter/material.dart';
import '../components/text_field.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3DBD3),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool isDesktop = constraints.maxWidth >= 900;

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
                          child: const _LoginForm(),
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
              child: const _LoginForm(),
            ),
          );
        },
      ),
    );
  }
}

class _LoginForm extends StatelessWidget {
  const _LoginForm();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Create account',
          style: TextStyle(
            fontSize: 64,
            fontFamily: "Mirza",
            height: 0.5,
            color: Color(0xFF1A0C19),
          ),
        ),
        const SizedBox(height: 14),
         Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Already have an account? ",
              style: TextStyle(
                fontSize: 36,
                fontFamily: "Alice",
                color: Color(0xFF1A0C19),
              ),
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                overlayColor: Colors.transparent,
              ),
              child: const Text(
                "Log in",
                style: TextStyle(
                  fontSize: 36,
                  fontFamily: "Alice",
                  color: Color(0xFF6D3C52),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 45),
        const CustomTextField(labelText: "Username"),
        const SizedBox(height: 30),
        const CustomTextField(labelText: "Email address"),
        const SizedBox(height: 30),
        const CustomTextField(labelText: "Password", isObscure: true),
        const SizedBox(height: 30),
        const CustomTextField(labelText: "Confirm Password", isObscure: true),
        const SizedBox(height: 47),
        SizedBox(
          width: double.infinity,
          height: 59,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: const Color(0xFF6D3C52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(54),
              ),
            ),
            child: const Text(
              "Log in",
              style: TextStyle(
                fontSize: 24,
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

