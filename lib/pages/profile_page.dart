import 'package:flutter/material.dart';
import '../Components/custom_button.dart';
import '../Components/custom_action_button.dart';
import '../components/app_header.dart';
import '../components/mobile_bottom_nav.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 600;

    Widget desktopContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Profile",
          style: TextStyle(
            color: Color(0xFF1A0C19),
            fontSize: 64,
            fontFamily: "Mirza",
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: const Color(0xBF775D68),
          ),
          child: Row(
            children: [
              ClipOval(
                child: SizedBox(
                  width: 71,
                  height: 71,
                  child: Image.asset(
                    'assets/images/userPhoto.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 24),
              const Text(
                'Username',
                style: TextStyle(
                  fontSize: 36,
                  color: Color(0xFF1A0C19),
                  fontFamily: "Mirza",
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              const Spacer(),
              const ImageIcon(
                AssetImage('assets/images/edit.png'),
                size: 49,
                color: Color(0xFF5B2A42),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        CustomButton(
          iconPath: 'assets/images/password.png',
          label: "Change password",
          onTap: () {},
        ),
        const SizedBox(height: 22),
        CustomButton(
          iconPath: 'assets/images/notification.png',
          label: "Notifications",
          onTap: () {},
        ),
        const SizedBox(height: 100),
        CustomActionButton(
          label: "Log out",
          isPrimary: true,
          onTap: () async {},
        ),
        const SizedBox(height: 18),
        CustomActionButton(
          label: "Delete account",
          isPrimary: false,
          onTap: () async {},
        ),
        const SizedBox(height: 40),
      ],
    );

    Widget mobileContent = Column(
      children: [
        const Text(
          "Profile",
          style: TextStyle(
            color: Color(0xFF1A0C19),
            fontSize: 36,
            fontFamily: "Mirza",
          ),
        ),
        const SizedBox(height: 22),
        ClipOval(
          child: SizedBox(
            width: 179,
            height: 179,
            child: Image.asset(
              'assets/images/userPhoto.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 21),
        const Text(
          'Username',
          style: TextStyle(
            fontSize: 26,
            color: Color(0xFF1A0C19),
            fontFamily: "Mirza",
          ),
        ),
        const SizedBox(height: 26),
        _MobileProfileItem(
          iconPath: 'assets/images/mobile_edit_profile.png',
          label: "Edit Profile",
          onTap: () {
            Navigator.pushNamed(context, '/editUser');
          },
        ),
        const SizedBox(height: 24),
        _MobileProfileItem(
          iconPath: 'assets/images/mobile_security.png',
          label: "Change password",
          onTap: () {},
        ),
        const SizedBox(height: 24),
        _MobileProfileItem(
          iconPath: 'assets/images/mobile_notification.png',
          label: "Notifications",
          onTap: () {},
        ),
        const SizedBox(height: 83),
        CustomActionButton(
          label: "Log out",
          isPrimary: true,
          onTap: () async {
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/login',
              (Route<dynamic> route) => false,
            );
          },
        ),
        const SizedBox(height: 10),
        CustomActionButton(
          label: "Delete account",
          isPrimary: false,
          onTap: () async {},
        ),
      ],
    );

    return Scaffold(
      backgroundColor: const Color(0xFFFADCD4),
      body: SafeArea(
        child: isMobile
            ? Padding(
                padding: const EdgeInsets.all(24),
                child: SingleChildScrollView(child: mobileContent),
              )
            : Column(
                children: [
                  const SizedBox(height: 36),
                  const AppHeader(),
                  const SizedBox(height: 40),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: SingleChildScrollView(child: desktopContent),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _MobileProfileItem extends StatelessWidget {
  final String iconPath;
  final String label;
  final VoidCallback onTap;

  const _MobileProfileItem({
    required this.iconPath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Row(
        children: [
          Container(
            width: 41,
            height: 41,
            decoration: const BoxDecoration(
              color: Color(0xFF6D3C52),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Image.asset(
                iconPath,
                width: 24,
                height: 24,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 20,
                color: Color(0xFF1A0C19),
                fontFamily: "Mirza",
              ),
            ),
          ),
          const Text(
            ">",
            style: TextStyle(
              fontSize: 20,
              color: Color(0xFF1A0C19),
              fontFamily: "Mirza",
            ),
          ),
        ],
      ),
    );
  }
}
