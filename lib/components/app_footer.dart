import 'package:flutter/material.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 390,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      color: const Color(0xFF6D3C52),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/logoSmall.png",
                      width: 158,
                      height: 158,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 20),
                    const Text(
                      "Nirvana",
                      style: TextStyle(
                        fontFamily: "Mirza",
                        fontSize: 64,
                        color: Color(0xFFF4DCD5),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 39),
                const Text(
                  "Immerse yourself in the enchanting\nlandscape of Asian deities and mythical\ncreatures.",
                  style: TextStyle(
                    fontFamily: "Alice",
                    fontSize: 24,
                    color: Color(0xFFFADCD4),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 227),
          Expanded(
            flex: 3,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _footerColumn("Company", [
                    "Home",
                    "About",
                    "FAQ",
                    "Contact",
                  ]),
                ),
                Expanded(
                  child: _footerColumn("Mythologies", [
                    "Japan Mythology",
                    "Chinese Mythology",
                    "Korean Mythology",
                    "Indonesian Mythology",
                    "Thai Mythology",
                  ]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _footerColumn(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: "Mirza",
            fontSize: 24,
            color: Color(0xFFF4DCD5),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              item,
              style: const TextStyle(
                fontFamily: "Mirza",
                fontSize: 32,
                color: Color(0xFFF4DCD5),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
