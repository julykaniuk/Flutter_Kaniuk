import 'package:flutter/material.dart';
import '../components/app_header.dart';
import '../components/app_footer.dart';
class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFADCD4),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const AppHeader(), 
            const SizedBox(height: 69),
            Center(
              child: Container(
                width: 1200,
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 200, child: _ContentsSidebar()),
                    SizedBox(width: 40),
                    Expanded(child: _ArticleContent()),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 74),
            const AppFooter(),
          ],
        ),
      ),
    );
  }
}

class _ContentsSidebar extends StatelessWidget {
  const _ContentsSidebar();

  @override
  Widget build(BuildContext context) {
    final items = [
      "Overview",
      "Attributes",
      "Family",
      "Mythology",
      "POP Culture",
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Contents",
          style: TextStyle(
            fontFamily: "Mirza",
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A0C19),
          ),
        ),
        const SizedBox(height: 10),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              item,
              style: const TextStyle(
                fontFamily: "Alice",
                fontSize: 24,
                color: Color(0xFF1A0C19),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ArticleContent extends StatelessWidget {
  const _ArticleContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       const Text(
          "... Goddes",
          style: TextStyle(
            fontFamily: "Mirza",
            fontSize: 36,
            color: Color(0xFF6D3C52),
          ),
        ),
        const SizedBox(height: 4),

        const Text(
          "NAME",
          style: TextStyle(
            fontFamily: "Mirza",
            fontSize: 128,
            height: 0.8,
            color: Color(0xFF1A0C19),
          ),
        ),
        const SizedBox(height: 24),
       ClipRRect(
          borderRadius: BorderRadius.circular(58),
          child: Image.asset(
            "assets/images/articleImage.png",
            width: double.infinity,
            height: 501,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 50),
        const _SectionBlock(
          title: "Overview",
          text:"text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text ",
        ),
        const SizedBox(height: 18),
        const _SectionBlock(
          title: "Attributes",
         text: "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text "
         ),
        const SizedBox(height: 18),
        const _SectionBlock(
          title: "Family",
          text: "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text "
          ),
        const SizedBox(height: 18),
        const _SectionBlock(
          title: "Mythology",
          text: "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text "
          ),
        const SizedBox(height: 18),
        const _SectionBlock(
          title: "POP Culture",
          text: "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text "
          ),
      ],
    );
  }
}

class _SectionBlock extends StatelessWidget {
  final String title;
  final String text;

  const _SectionBlock({required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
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
        Text(
          text,
          style: const TextStyle(
            fontFamily: "Alice",
            fontSize: 24,
            color: Color(0xFF000000),
          ),
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }
}
