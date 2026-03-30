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
    final screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 600;

    return Container(
      width: isMobile ? 165 : 511,
      height: isMobile ? 93 : 292,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 5 : 18,
        vertical: isMobile ? 5 : 15,
      ),
      decoration: BoxDecoration(
        color: const Color(0x80775D68),
        borderRadius: BorderRadius.circular(isMobile ? 20 : 36),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(isMobile ? 16 : 36),
            child: Image.asset(
              imagePath,
              width: isMobile ? 63 : 196,
              height: isMobile ? 84 : 262,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(width: isMobile ? 10 : 24),

          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: isMobile ? 4 : 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: isMobile ? 2 : null,
                    overflow: isMobile ? TextOverflow.ellipsis : null,
                    style: TextStyle(
                      fontFamily: "Mirza",
                      fontSize: isMobile ? 16 : 48,
                      color: const Color(0xFF1A0C19),
                    ),
                  ),

                  const Spacer(),

                  SizedBox(
                    width: isMobile ? 47 : 161,
                    height: isMobile ? 23 : 78,
                    child: OutlinedButton(
                      onPressed: onTap,
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        side: BorderSide(
                          color: const Color(0xFFFADCD4),
                          width: isMobile ? 1.5 : 2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                      child: Text(
                        "View →",
                        style: TextStyle(
                          fontFamily: "Alice",
                          fontSize: isMobile ? 12 : 32,
                          color: const Color(0xFFFADCD4),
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
