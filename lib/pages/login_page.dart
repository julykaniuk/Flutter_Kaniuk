import 'package:flutter/material.dart';
import '../components/text_field.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFADCD4),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool isDesktop = constraints.maxWidth >= 900;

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
                          child: const _LoginForm(),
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

          return SingleChildScrollView(
            padding: EdgeInsets.zero,
            child: const _LoginForm(),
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
          'Hello! Welcome back',
          style: TextStyle(
            fontSize: 64,
            height: 0.05,
            fontFamily: "Mirza",
            color: Color(0xFF1A0C19),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Dont Have an account? ",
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
                "Create",
                style: TextStyle(
                  fontSize: 36,
                  fontFamily: "Alice",
                  color: Color(0xFF6D3C52),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 54),
        const CustomTextField(labelText: "Username"),
        const SizedBox(height: 30),
        const CustomTextField(labelText: "Password", isObscure: true),
        const SizedBox(height: 20),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              overlayColor: Colors.transparent,
            ),
            child: const Text(
              "Reset Password",
              style: TextStyle(
                fontSize: 24,
                fontFamily: "Alice",
                color: Color(0xFF6D3C52),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 59,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: const Color(0xFF6D3C52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: const Text(
              "Create",
              style: TextStyle(
                fontSize: 24,
                fontFamily: "Alice",
                color: const Color(0xFFFADCD4),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Container(height: 1, color: const Color(0xFF6D3C52)),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14),
              child: Text(
                "or",
                style: TextStyle(
                  fontSize: 26,
                  fontFamily: "Alice",
                  color: Color(0xFF6D3C52),
                ),
              ),
            ),
            Expanded(
              child: Container(height: 1, color: const Color(0xFF6D3C52)),
            ),
          ],
        ),
        const SizedBox(height: 41),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SocialButton(
              imagePath: 'assets/images/googleIcon.png',
              onTap: () {},
            ),
            const SizedBox(width: 70),
            SocialButton(
              imagePath: 'assets/images/facebookIcon.png',
              onTap: () {},
            ),
            const SizedBox(width: 70),
            SocialButton(
              imagePath: 'assets/images/appleIcon.png',
              onTap: () {},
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

  const SocialButton({super.key, required this.imagePath, required this.onTap});

  @override
  State<SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<SocialButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: isHovered
                ? const Color(0xFF6D3C52)
                : const Color(0xFFF8F5F4),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Image.asset(
              widget.imagePath,
              width: 48,
              height: 48,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
