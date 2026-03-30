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
    final bool isMobile = MediaQuery.of(context).size.width < 600;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(isMobile ? 20 : 34),
      child: Container(
        width: double.infinity,
        height: isMobile ? 44 : 76,
        padding: EdgeInsets.symmetric(
          vertical: isMobile ? 15 : 16,
          horizontal: isMobile ? 12 : 16,
        ),
        decoration: BoxDecoration(
          color: isPrimary ? const Color(0xFF4B2137) : const Color(0xBF775D68),
          borderRadius: BorderRadius.circular(isMobile ? 34 : 34),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: isMobile ? 16 : 36,
              fontFamily: "Mirza",
              color: isPrimary
                  ? const Color(0xFFFADCD4)
                  : const Color(0xFFFAD4D4),
            ),
          ),
        ),
      ),
    );
  }
}
