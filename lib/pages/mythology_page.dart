import 'package:flutter/material.dart';
import '../components/app_header.dart';
import '../components/app_footer.dart';
import '../components/mythology_card.dart';
import '../components/mobile_bottom_nav.dart';

class MythologyPage extends StatelessWidget {
  const MythologyPage({super.key});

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
            ? const _MobileInfoPage()
            : SingleChildScrollView(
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
                                  constraints:
                                      const BoxConstraints(maxWidth: 1200),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                          child: AppHeader(
                            backgroundColor: Color(0x99E7D3CD),
                          ),
                        ),
                      ],
                    ),
                    const AppFooter(),
                  ],
                ),
              ),
      );
    },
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
                title: "Goddess\nName",
                imagePath: "assets/images/Goddes.png",
                onTap: () {
                  Navigator.pushNamed(context, '/detail');                },
              ),
            ),
            SizedBox(
              width: cardWidth,
             child: MythologyCard(
                title: "Goddess\nName",
                imagePath: "assets/images/Goddes.png",
                onTap: () {
                  Navigator.pushNamed(context, '/detail');
                },
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: MythologyCard(
                title: "Goddess\nName",
                imagePath: "assets/images/Goddes.png",
                onTap: () {
                  Navigator.pushNamed(context, '/detail');
                },
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: MythologyCard(
                title: "Goddess\nName",
                imagePath: "assets/images/Goddes.png",
                onTap: () {
                  Navigator.pushNamed(context, '/detail');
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
            "Korean\nMythology",
            style: TextStyle(
              fontFamily: "Mirza",
              fontSize: 30,
              height: 1.05,
              color: Color(0xFF1A0C19),
            ),
          ),
        ),
        SizedBox(width: 12),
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
          "Korean mythology is a rich tapestry of legends, myths, and folklore that has developed under the influences of shamanism, Buddhism, and Confucianism. Its central narratives encompass stories of divine founders, nature spirits, heroes, and legendary rulers, all of which shape the national identity of the Korean people. These myths often intertwine with historical events, conveying moral lessons, values, and perspectives on the structure of the universe.\n\n"
          "One of the primary narratives is the tale of Dangun, the mythical founder of the first Korean state, Gojoseon. According to legend, Dangun was the son of a heavenly king who descended to Earth to create an ideal nation. This story emphasizes the importance of celestial blessing and harmony between humans and nature, illustrating the deep spiritual connections within Korean culture.\n\n"
          "Nature spirits, known as *sanshin*, and local deities such as water and forest spirits also play significant roles in Korean beliefs. These spirits are considered guardians of specific places, and offerings are often made to them for protection and well-being. Such beliefs are deeply rooted in traditional shamanic practices that continue to be preserved in cultural rituals and celebrations.\n\n"
          "Korean mythology is characterized not only by complex pantheons of gods and spirits but also by the portrayal of familial relationships and social norms. Many myths recount themes of justice, love for one’s homeland, respect for ancestors, and self-sacrifice—traits that remain fundamental in Korean culture today. Through these stories, the rich heritage of Korea continues to resonate, reflecting the values and beliefs that have shaped its society over centuries.",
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
          title: "Goddess\nName",
          imagePath: "assets/images/Goddes.png",
          onTap: () {
            Navigator.pushNamed(context, '/detail');
          },
        ),
        MythologyCard(
          title: "Goddess\nName",
          imagePath: "assets/images/Goddes.png",
          onTap: () {
            Navigator.pushNamed(context, '/detail');
          },
        ),
        MythologyCard(
          title: "Goddess\nName",
          imagePath: "assets/images/Goddes.png",
          onTap: () {
            Navigator.pushNamed(context, '/detail');
          },
        ),
       MythologyCard(
          title: "Goddess\nName",
          imagePath: "assets/images/Goddes.png",
          onTap: () {
            Navigator.pushNamed(context, '/detail');
          },
        ),],
    );
  }
}
