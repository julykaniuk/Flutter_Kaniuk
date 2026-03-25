import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';

import '../Components/custom_button.dart';
import '../Components/custom_action_button.dart';
import '../components/app_header.dart';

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
    bool isMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);

    Widget content = Column(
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

    return Scaffold(
      backgroundColor: const Color(0xFFFADCD4),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 36),
            const AppHeader(),
            const SizedBox(height: 40),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: isMobile
                    ? SingleChildScrollView(child: content)
                    : SingleChildScrollView(child: content),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
