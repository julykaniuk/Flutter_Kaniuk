import 'package:flutter/material.dart';
import '../components/app_header.dart';
import '../components/app_footer.dart';
import '../components/mythology_card.dart';

class MythologyPage extends StatelessWidget {
  const MythologyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFADCD4),
      body: SingleChildScrollView(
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
                        "assets/images/mythology.png",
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
                                _buildCardsSection(),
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
            "Korean \nMythology",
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
                "I will descend from the heavens and build a nation where all people can live in peace and prosperity under the guidance of the Heavens.",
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
          child: Divider(color: const Color(0xFF775D68), thickness: 3),
        ),
        const SizedBox(height: 59),
        const Text(
          "Korean mythology is a rich tapestry of legends, myths, and folklore that has developed under the influences of shamanism, Buddhism, and Confucianism. Its central narratives encompass stories of divine founders, nature spirits, heroes, and legendary rulers, all of which shape the national identity of the Korean people. These myths often intertwine with historical events, conveying moral lessons, values, and perspectives on the structure of the universe.\n\n"
          "One of the primary narratives is the tale of Dangun, the mythical founder of the first Korean state, Gojoseon. According to legend, Dangun was the son of a heavenly king who descended to Earth to create an ideal nation. This story emphasizes the importance of celestial blessing and harmony between humans and nature, illustrating the deep spiritual connections within Korean culture.\n\n"
          "Nature spirits, known as *sanshin*, and local deities such as water and forest spirits also play significant roles in Korean beliefs. These spirits are considered guardians of specific places, and offerings are often made to them for protection and well-being. Such beliefs are deeply rooted in traditional shamanic practices that continue to be preserved in cultural rituals and celebrations.\n\n"
          "Korean mythology is characterized not only by complex pantheons of gods and spirits but also by the portrayal of familial relationships and social norms. Many myths recount themes of justice, love for one’s homeland, respect for ancestors, and self-sacrifice—traits that remain fundamental in Korean culture today. Through these stories, the rich heritage of Korea continues to resonate, reflecting the values and beliefs that have shaped its society over centuries.",
          style: TextStyle(
            fontFamily: "Alice",
            fontSize: 32,
            color: Color(0xFF1A0C19),
          ),
        ),
        const SizedBox(height: 61),
        const Text(
          "Characters of myths",
           style: TextStyle(
            fontFamily: "Mirza",
            fontSize: 64,
            color: Color(0xFF1A0C19),
          ),
        ),
      ],
    );
  }

  Widget _buildCardsSection() {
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
                onTap: () {},
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: MythologyCard(
                title: "Goddess\nName",
                imagePath: "assets/images/Goddes.png",
                onTap: () {},
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: MythologyCard(
                title: "Goddess\nName",
                imagePath: "assets/images/Goddes.png",
                onTap: () {},
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: MythologyCard(
                title: "Goddess\nName",
                imagePath: "assets/images/Goddes.png",
                onTap: () {},
              ),
            ),
          ],
        );
      },
    );
  }
}
