import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String labelText;
  final bool isObscure;
  final String? initialText;

  const CustomTextField({
    Key? key,
    required this.labelText,
    this.isObscure = false,
    this.initialText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 600;

    return TextField(
      obscureText: isObscure,
      style: TextStyle(
        color: const Color(0xFF6D3C52),
        fontSize: isMobile ? 16 : 24,
        fontFamily: "Alice",
      ),
      decoration: InputDecoration(
        hintText: labelText,
        hintStyle: TextStyle(
          color: const Color(0xFF6D3C52),
          fontSize: isMobile ? 16 : 24,
        ),

        contentPadding: EdgeInsets.symmetric(
          horizontal: isMobile ? 14 : 18,
          vertical: isMobile ? 12 : 16,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isMobile ? 17 : 18),
          borderSide: BorderSide(
            color: const Color(0xFF4B2137),
            width: isMobile ? 2 : 3,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isMobile ? 17 : 18),
          borderSide: BorderSide(
            color: const Color(0xFF4B2137),
            width: isMobile ? 2 : 3,
          ),
        ),
      ),
    );
  }
}
