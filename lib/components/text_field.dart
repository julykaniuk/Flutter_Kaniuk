import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  // final TextEditingController controller;
  final String labelText;
  final bool isObscure;
  final String? initialText;

  const CustomTextField({
    Key? key,
    // required this.controller,
    required this.labelText,
    this.isObscure = false,
    this.initialText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
      // if (initialText != null && initialText!.isNotEmpty) {
    //   controller.text = initialText!;
    // }
    return TextField(
        // controller: controller,
      obscureText: isObscure,
      style: const TextStyle(
        color: Color(0xFF6D3C52),
        fontSize: 24,
        fontFamily: "Alice",
      ),
      decoration: InputDecoration(
        hintText: labelText,
        hintStyle: const TextStyle(
          color: Color(0xFF6D3C52),
          fontSize: 24,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xFF4B2137), width: 3),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xFF4B2137), width: 3),
        ),
      ),
    );
  }
}
