import 'package:flutter/material.dart';
import '../components/app_header.dart';
import '../components/app_footer.dart';
import '../components/mythology_card.dart';
import '../components/mobile_bottom_nav.dart';

class InfoPage extends StatefulWidget {
  const InfoPage({super.key});

  @override
  _InfoPageState createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
   final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFADCD4),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool isMobile = constraints.maxWidth < 600;

          if (isMobile) {
            return const _MobileInfoPage();
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    Column(
                      children: [
                        SizedBox(
                          height: 528,
                          width: double.infinity,
                          child: Image.asset(
                            "assets/images/backroundInfo.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          color: const Color(0xFFFADCD4),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1200),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 78),
                                  _buildTopSection(),
                                  const SizedBox(height: 26),
                                  _buildMainText(),
                                  const SizedBox(height: 56),
                                  _buildCardsSection(context),
                                  const SizedBox(height: 152),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Positioned(
                      top: 24,
                      left: 0,
                      right: 0,
                      child: AppHeader(backgroundColor: Color(0x99E7D3CD)),
                    ),
                  ],
                ),
                const AppFooter(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(
          flex: 3,
          child: Text(
            "Asian\nMythology",
            style: TextStyle(
              fontFamily: "Mirza",
              fontSize: 96,
              color: Color(0xFF1A0C19),
            ),
          ),
        ),
        const SizedBox(width: 50),
        Expanded(
          flex: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                '"The heavens are wide and the earth vast, but\n'
                'without the spirit of life, they are empty shells. I\n'
                'molded the first humans from yellow clay, giving\n'
                'them breath, so they may fill the world with their\n'
                'laughter and sorrow."',
                style: TextStyle(
                  fontFamily: "Alice",
                  fontSize: 26,
                  color: Color(0xFF1A0C19),
                ),
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMainText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: const Divider(color: Color(0xFF775D68), thickness: 3),
        ),
        const SizedBox(height: 49),
        const Text(
          "Asian mythology is a captivating realm of stories, gods, spirits, and supernatural beings that reflect the deep cultural and spiritual heritage of the continent. Spanning across different countries, such as China, Japan, Korea, Thailand, and Indonesia, these myths are woven with rich symbolism and profound moral lessons that continue to shape local traditions and beliefs. Each region’s mythology is uniquely influenced by its history, environment, and religious practices, yet common themes of nature worship, harmony, and the relationship between humans and the divine can be found throughout.\n\n"
          "In Asian mythology, deities often represent natural elements like rivers, mountains, and forests, symbolizing humanity’s deep connection with nature. For example, Chinese dragons are seen as powerful guardians of water and prosperity, while Japanese kami embody the spirit of natural phenomena. Korean myths, meanwhile, tell of mountain gods who watch over the land, and Thai folklore speaks of Nagas, mystical serpents that protect sacred places. In Indonesia, tales of gods and spirits are intricately linked to local landscapes and agricultural cycles, highlighting a harmonious balance between people and nature.\n\n"
          "These myths are not merely stories of the past; they continue to live on through festivals, rituals, and art, serving as a source of cultural identity and a guide for moral conduct. From heroic adventures and cosmic battles to tales of creation and destruction, Asian mythology offers a timeless exploration of humanity’s place within the universe and our eternal quest for understanding and harmony.",
          style: TextStyle(
            fontFamily: "Alice",
            fontSize: 32,
            color: Color(0xFF1A0C19),
          ),
        ),
      ],
    );
  }

  Widget _buildCardsSection(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 40.0;
        final cardWidth = (constraints.maxWidth - spacing) / 2;

        return Wrap(
          spacing: spacing,
          runSpacing: 60,
          children: [
            SizedBox(
              width: cardWidth,
              child: MythologyCard(
                title: "Japan\nMythology",
                imagePath: "assets/images/Japan_mythology_item.png",
                onTap: () {
                  Navigator.pushNamed(context, '/mythology');
                },
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: MythologyCard(
                title: "Chinese\nMythology",
                imagePath: "assets/images/Chinese_mythology_item.png",
                onTap: () {
                  Navigator.pushNamed(context, '/mythology');
                },
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: MythologyCard(
                title: "Korea\nMythology",
                imagePath: "assets/images/Korea_mythology_item.png",
                onTap: () {
                  Navigator.pushNamed(context, '/mythology');
                },
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: MythologyCard(
                title: "Thailand\nMythology",
                imagePath: "assets/images/Thailand_mythology_item.png",
                onTap: () {
                  Navigator.pushNamed(context, '/mythology');
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MobileInfoPage extends StatelessWidget {
  const _MobileInfoPage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMobileTopBanner(),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMobileTopSection(),
                const SizedBox(height: 25),
                _buildMobileMainText(),
                const SizedBox(height: 17),
                _buildMobileCardsSection(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileTopBanner() {
    return SizedBox(
      width: double.infinity,
      height: 196,
      child: Image.asset(
        "assets/images/mobile_asianmyth_backround.png",
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildMobileTopSection() {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Text(
            "Asian\nMythology",
            style: TextStyle(
              fontFamily: "Mirza",
              fontSize: 30,
              height: 1.05,
              color: Color(0xFF1A0C19),
            ),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          flex: 5,
          child: Text(
            '"The heavens are wide and the earth vast, but without the spirit of life, they are empty shells. I molded the first humans from yellow clay, giving them breath, so they may fill the world with their laughter and sorrow."',
            style: TextStyle(
              fontFamily: "Alice",
              fontSize: 12,
              height: 1.2,
              color: Color(0xFF1A0C19),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileMainText() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: Divider(color: const Color(0xFF775D68), thickness: 1),
        ),
        const SizedBox(height: 11),
        Text(
          "Asian mythology is a captivating realm of stories, gods, spirits, and supernatural beings that reflect the deep cultural and spiritual heritage of the continent. Spanning across different countries, such as China, Japan, Korea, Thailand, and Indonesia, these myths are woven with rich symbolism and profound moral lessons that continue to shape local traditions and beliefs. Each region’s mythology is uniquely influenced by its history, environment, and religious practices, yet common themes of nature worship, harmony, and the relationship between humans and the divine can be found throughout.\n\n"
          "In Asian mythology, deities often represent natural elements like rivers, mountains, and forests, symbolizing humanity’s deep connection with nature. For example, Chinese dragons are seen as powerful guardians of water and prosperity, while Japanese kami embody the spirit of natural phenomena. Korean myths, meanwhile, tell of mountain gods who watch over the land, and Thai folklore speaks of Nagas, mystical serpents that protect sacred places. In Indonesia, tales of gods and spirits are intricately linked to local landscapes and agricultural cycles, highlighting a harmonious balance between people and nature.\n\n"
          "These myths are not merely stories of the past; they continue to live on through festivals, rituals, and art, serving as a source of cultural identity and a guide for moral conduct. From heroic adventures and cosmic battles to tales of creation and destruction, Asian mythology offers a timeless exploration of humanity’s place within the universe and our eternal quest for understanding and harmony.",
          style: TextStyle(
            fontFamily: "Alice",
            fontSize: 12,
            height: 1.25,
            color: Color(0xFF1A0C19),
          ),
        ),
      ],
    );
  }

   Widget _buildMobileCardsSection(BuildContext context) {
  return GridView.count(
    crossAxisCount: 2,
    crossAxisSpacing: 10,
    mainAxisSpacing: 10,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    childAspectRatio: 183 / 110,
    children: [
      MythologyCard(
        title: "Japan\nMythology",
        imagePath: "assets/images/Japan_mythology_item.png",
        onTap: () {
          Navigator.pushNamed(context, '/mythology');
        },
      ),
      MythologyCard(
        title: "Chinese\nMythology",
        imagePath: "assets/images/Chinese_mythology_item.png",
        onTap: () {
          Navigator.pushNamed(context, '/mythology');
        },
      ),
      MythologyCard(
        title: "Korean\nMythology",
        imagePath: "assets/images/Korea_mythology_item.png",
        onTap: () {
          Navigator.pushNamed(context, '/mythology');
        },
      ),
      MythologyCard(
        title: "Thailand\nMythology",
        imagePath: "assets/images/Thailand_Mythology_item.png",
        onTap: () {
          Navigator.pushNamed(context, '/mythology');
        },
      ),
    ],
  );
}
}
