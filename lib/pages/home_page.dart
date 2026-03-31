import 'package:flutter/material.dart';
import '../components/app_header.dart';
import '../components/app_footer.dart';
import '../components/mythology_card.dart';
import '../components/mobile_bottom_nav.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
      backgroundColor: const Color(0xFFF3DDD7),
      
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool isMobile = constraints.maxWidth < 600;

          if (isMobile) {
            return const _MobileHomePage();
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                const AppHeader(),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 28,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeroSection(),
                      const SizedBox(height: 116),
                     _buildCardsSection(context),
                      const SizedBox(height: 116),
                      _buildInfoSection(context),
                      const SizedBox(height: 142),
                      _buildQuoteSection(),
                      const SizedBox(height: 50),
                      _buildBottomLinks(),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
                const AppFooter(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeroSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 1,
          child: SizedBox(
            height: 737,
            child: Padding(
              padding: const EdgeInsets.only(left: 131),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Asian\nEncyclopedia of\nMythology",
                    style: TextStyle(
                      fontFamily: "Mirza",
                      fontSize: 64,
                      color: Color(0xFF1A0C19),
                    ),
                  ),
                  Text(
                    "Everything you can imagine is real.",
                    style: TextStyle(
                      fontFamily: "Alice",
                      fontSize: 24,
                      color: Color(0xFF1A0C19),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Align(
            alignment: Alignment.topCenter,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(41),
              child: SizedBox(
                width: 582,
                height: 737,
                child: Image.asset(
                  "assets/images/mainImage.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCardsSection(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          MythologyCard(
            title: "Japan\nMythology",
            imagePath: "assets/images/Japan_mythology_item.png",
            onTap: () {
              Navigator.pushNamed(context, '/mythology');
            },
          ),
          const SizedBox(width: 25),
          MythologyCard(
            title: "Chinese\nMythology",
            imagePath: "assets/images/Chinese_mythology_item.png",
            onTap: () {
              Navigator.pushNamed(context, '/mythology');
            },
          ),
          const SizedBox(width: 25),
          MythologyCard(
            title: "Korean\nMythology",
            imagePath: "assets/images/Korea_mythology_item.png",
            onTap: () {
              Navigator.pushNamed(context, '/mythology');
            },
          ),
          const SizedBox(width: 25),
          MythologyCard(
            title: "Thailand\nMythology",
            imagePath: "assets/images/Thailand_mythology_item.png",
            onTap: () {
              Navigator.pushNamed(context, '/mythology');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 1200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "A Rich Cultural Heritage",
              style: TextStyle(
                fontFamily: "Mirza",
                fontSize: 64,
                color: Color(0xFF1A0C19),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Asian mythology encompasses a vast collection of legends, beliefs, and traditions\n"
              "spanning diverse cultures such as Chinese, Japanese, Indian, and Southeast Asian.\n"
              "These myths are deeply intertwined with the history, religion, and philosophies of\n"
              "each region, shaping local customs and worldviews. Featuring a variety of gods,\n"
              "spirits, and mythical creatures, Asian mythology explores themes of creation, the\n"
              "struggle between good and evil, and the connection between humans and nature.\n"
              "These stories not only reflect the values and aspirations of different societies but\n"
              "also continue to inspire art, literature, and spiritual practice today.",
              style: TextStyle(
                fontFamily: "Alice",
                fontSize: 32,
                color: Color(0xFF1A0C19),
              ),
            ),
            const SizedBox(height: 45),
            Center(
              child: SizedBox(
                width: 566,
                height: 105,
                child: ElevatedButton(
                  onPressed: () {
                     Navigator.pushNamed(context, '/info');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4B2137),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(34),
                    ),
                  ),
                  child: const Text(
                    "View",
                    style: TextStyle(
                      fontFamily: "Alice",
                      fontSize: 64,
                      color: Color(0xFFFADCD4),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuoteSection() {
    return Center(
      child: SizedBox(
        width: 1200,
        child: Text(
          "\"It is not enough to acquire knowledge; it must be applied. It\n"
          "is not enough to merely wish; one must act.\"\n"
          "– Johann Wolfgang von Goethe",
          style: const TextStyle(
            fontFamily: "Mirza",
            fontSize: 40,
            color: Color(0xFF1A0C19),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomLinks() {
    return Column(
      children: [
        const Divider(color: Color(0xFF775D68), thickness: 3),
        const SizedBox(height: 44),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            BottomLinkItem(title: "About us", onTap: () {}),
            BottomLinkItem(title: "FAQ", onTap: () {}),
            BottomLinkItem(title: "Contact", onTap: () {}),
          ],
        ),
        const SizedBox(height: 40),
        const Divider(color: Color(0xFF775D68), thickness: 3),
      ],
    );
  }
}

class _MobileHomePage extends StatelessWidget {
  const _MobileHomePage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMobileHeroSection(), 

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMobileCardsSection(context),
                const SizedBox(height: 14),
                _buildMobileInfoSection(context),
                const SizedBox(height: 25),
                _buildMobileQuoteSection(),
                const SizedBox(height: 14),
                _buildMobileBottomLinks(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileHeroSection() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(0),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          SizedBox(
            width: double.infinity,
            height: 309,
            child: Image.asset(
              "assets/images/mobile_home_backround.png",
              fit: BoxFit.cover,
            ),
          ),
         
          const Padding(
            padding: EdgeInsets.only(left: 18, right: 120),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Asian\nEncyclopedia of\nMythology",
                  style: TextStyle(
                    fontFamily: "Mirza",
                    fontSize: 24,
                    height: 1.05,
                    color: Color(0xFF1A0C19),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Everything you can imagine\nis real.",
                  style: TextStyle(
                    fontFamily: "Alice",
                    fontSize: 12,
                    height: 1.15,
                    color: Color(0xFF1A0C19),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileCardsSection(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(
            width: 183,
            child: MythologyCard(
              title: "Japan\nMythology",
              imagePath: "assets/images/Japan_mythology_item.png",
              onTap: () {
                Navigator.pushNamed(context, '/mythology');
              },
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 183,
            child: MythologyCard(
              title: "Chinese\nMythology",
              imagePath: "assets/images/Chinese_mythology_item.png",
              onTap: () {
                Navigator.pushNamed(context, '/mythology');
              },
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 183,
            child: MythologyCard(
              title: "Korean\nMythology",
              imagePath: "assets/images/Korea_mythology_item.png",
              onTap: () {
                Navigator.pushNamed(context, '/mythology');
              },
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 183,
            child: MythologyCard(
              title: "Thailand\nMythology",
              imagePath: "assets/images/Thailand_Mythology_item.png",
              onTap: () {
                Navigator.pushNamed(context, '/mythology');
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileInfoSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "A Rich Cultural Heritage",
          style: TextStyle(
            fontFamily: "Mirza",
            fontSize: 26,
            height: 1,
            color: Color(0xFF1A0C19),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          "Asian mythology encompasses a vast collection of legends, beliefs, and traditions spanning diverse cultures such as Chinese, Japanese, Indian, and Southeast Asian. These myths are deeply intertwined with the history, religion, and philosophies of each region, shaping local customs and worldviews. Featuring a variety of gods, spirits, and mythical creatures, Asian mythology explores themes of creation, the struggle between good and evil, and the connection between humans and nature. These stories not only reflect the values and aspirations of different societies but also continue to inspire art, literature, and spiritual practices today.",
          style: TextStyle(
            fontFamily: "Alice",
            fontSize: 12,
            height: 1.25,
            color: Color(0xFF1A0C19),
          ),
        ),
        const SizedBox(height: 17),
        SizedBox(
          width: double.infinity,
          height: 30,
          child: ElevatedButton(
            onPressed: () {
                MobileNavigationPage.changeTab(context, 1);
            },
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: const Color(0xFF4B2137),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(34),
              ),
            ),
            child: const Text(
              "View",
              style: TextStyle(
                fontFamily: "Alice",
                fontSize: 16,
                color: Color(0xFFFADCD4),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileQuoteSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0x80775D68),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "❝",
            style: TextStyle(fontSize: 34, color: Color(0xFFFADCD4), height: 1),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              "\"It is not enough to acquire knowledge; it must be applied. It is not enough to merely wish; one must act.\"\n– Johann Wolfgang von Goethe",
              style: TextStyle(
                fontFamily: "Mirza",
                fontSize: 12,
                height: 1.2,
                color: Color(0xFF1A0C19),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileBottomLinks() {
    return Column(
      children: [
        const Divider(color: Color(0xFF775D68), thickness: 1),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            BottomLinkItemMobile(title: "About us", onTap: () {}),
            BottomLinkItemMobile(title: "FAQ", onTap: () {}),
            BottomLinkItemMobile(title: "Contact", onTap: () {}),
          ],
        ),
        const SizedBox(height: 20),
        const Divider(color: Color(0xFF775D68), thickness: 1),
      ],
    );
  }
}

class BottomLinkItem extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const BottomLinkItem({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap ?? () {},
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        overlayColor: Colors.transparent,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Column(
        children: [
          const Text(
            "Read more",
            style: TextStyle(
              fontFamily: "Alice",
              fontSize: 24,
              color: Color(0xFF1A0C19),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontFamily: "Mirza",
              fontSize: 64,
              color: Color(0xFF1A0C19),
            ),
          ),
        ],
      ),
    );
  }
}

class BottomLinkItemMobile extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const BottomLinkItemMobile({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap ?? () {},
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        overlayColor: Colors.transparent,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Column(
        children: [
          const Text(
            "Read more",
            style: TextStyle(
              fontFamily: "Alice",
              fontSize: 12,
              color: Color(0xFF1A0C19),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            title,
            style: const TextStyle(
              fontFamily: "Mirza",
              fontSize: 20,
              color: Color(0xFF1A0C19),
            ),
          ),
        ],
      ),
    );
  }
}
