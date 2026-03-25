import 'package:flutter/material.dart';

class MythologyCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final VoidCallback? onTap;

  const MythologyCard({
    super.key,
    required this.title,
    required this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 512,
      height: 292,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      decoration: BoxDecoration(
        color: const Color(0x80775D68),
        borderRadius: BorderRadius.circular(36),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(36),
            child: Image.asset(
              imagePath,
              width: 196,
              height: 262,
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: "Mirza",
                      fontSize: 48,
                      color: Color(0xFF1A0C19),
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: 161,
                    height: 78,
                    child: OutlinedButton(
                      onPressed: onTap,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Color(0xFFFADCD4),
                          width: 2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                      child: const Text(
                        "View →",
                        style: TextStyle(
                          fontFamily: "Alice",
                          fontSize: 32,
                          color: Color(0xFFFADCD4),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
