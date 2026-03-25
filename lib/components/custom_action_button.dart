import 'package:flutter/material.dart';

class CustomActionButton extends StatelessWidget {
  final String label;
  final bool isPrimary;
  final VoidCallback onTap;

  const CustomActionButton({
    super.key,
    required this.label,
    required this.isPrimary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(34),
      child: Container(
        height: 76,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: isPrimary ? const Color(0xFF4B2137) : const Color(0xBF775D68),
          borderRadius: BorderRadius.circular(34),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 36,
              fontFamily: "Mirza",
              color: isPrimary ? const Color(0xFFFADCD4) : const Color(0xFFFAD4D4),
            ),
          ),
        ),
      ),
    );
  }
}