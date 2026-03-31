import 'package:flutter/material.dart';
import '../components/app_header.dart';
import '../components/app_footer.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

   @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 600;

        return Scaffold(
          backgroundColor: const Color(0xFFFADCD4),
          appBar: isMobile
              ? AppBar(
                  backgroundColor: const Color(0xFFFADCD4),
                  elevation: 0,
                  automaticallyImplyLeading: false,
                  titleSpacing: 0,
                  scrolledUnderElevation: 0,
                  title: Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: 40,
                        height: 40,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          icon: Image.asset('assets/images/back-button.png'),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ),
                  ),
                )
              : null,
          body: isMobile
              ? const _MobileDetailPage()
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      const AppHeader(),
                      const SizedBox(height: 69),
                      Center(
                        child: SizedBox(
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
      },
    );
  }
}

class _MobileDetailPage extends StatelessWidget {
  const _MobileDetailPage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_ArticleContentMobile()],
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
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "... Goddes",
          style: TextStyle(
            fontFamily: "Mirza",
            fontSize: 36,
            color: Color(0xFF6D3C52),
          ),
        ),
        SizedBox(height: 4),
        Text(
          "NAME",
          style: TextStyle(
            fontFamily: "Mirza",
            fontSize: 128,
            height: 0.8,
            color: Color(0xFF1A0C19),
          ),
        ),
        SizedBox(height: 24),
        _ArticleImageDesktop(),
        SizedBox(height: 50),
        _SectionBlock(
          title: "Overview",
          text:
              "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text ",
        ),
        SizedBox(height: 18),
        _SectionBlock(
          title: "Attributes",
          text:
              "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text ",
        ),
        SizedBox(height: 18),
        _SectionBlock(
          title: "Family",
          text:
              "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text ",
        ),
        SizedBox(height: 18),
        _SectionBlock(
          title: "Mythology",
          text:
              "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text ",
        ),
        SizedBox(height: 18),
        _SectionBlock(
          title: "POP Culture",
          text:
              "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text ",
        ),
      ],
    );
  }
}

class _ArticleContentMobile extends StatelessWidget {
  const _ArticleContentMobile();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "... Goddes",
          style: TextStyle(
            fontFamily: "Mirza",
            fontSize: 24,
            color: Color(0xFF6D3C52),
          ),
        ),
        SizedBox(height: 2),
        Text(
          "NAME",
          style: TextStyle(
            fontFamily: "Mirza",
            fontSize: 36,
            height: 0.95,
            color: Color(0xFF1A0C19),
          ),
        ),
        SizedBox(height: 6),
        _ArticleImageMobile(),
        SizedBox(height: 24),
        _SectionBlockMobile(
          title: "Overview",
          text:
              "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text ",
        ),
        SizedBox(height: 20),
        _SectionBlockMobile(
          title: "Attributes",
          text:
              "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text ",
        ),
        SizedBox(height: 20),
        _SectionBlockMobile(
          title: "Family",
          text:
              "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text ",
        ),
        SizedBox(height: 20),
        _SectionBlockMobile(
          title: "Mythology",
          text:
              "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text ",
        ),
        SizedBox(height: 20),
        _SectionBlockMobile(
          title: "POP Culture",
          text:
              "text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text ",
        ),
      ],
    );
  }
}

class _ArticleImageDesktop extends StatelessWidget {
  const _ArticleImageDesktop();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(58),
      child: Image.asset(
        "assets/images/articleImage.png",
        width: double.infinity,
        height: 501,
        fit: BoxFit.cover,
      ),
    );
  }
}

class _ArticleImageMobile extends StatelessWidget {
  const _ArticleImageMobile();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(36),
      child: Image.asset(
        "assets/images/articleImage.png",
        width: double.infinity,
        height: 185,
        fit: BoxFit.cover,
      ),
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

class _SectionBlockMobile extends StatelessWidget {
  final String title;
  final String text;

  const _SectionBlockMobile({required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: "Mirza",
            fontSize: 20,
            height: 1,
            color: Color(0xFF1A0C19),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          text,
          style: const TextStyle(
            fontFamily: "Alice",
            fontSize: 12,
            height: 1.25,
            color: Color(0xFF000000),
          ),
          textAlign: TextAlign.left,
        ),
      ],
    );
  }
}
