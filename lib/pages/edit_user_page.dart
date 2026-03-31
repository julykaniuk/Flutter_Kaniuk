import 'package:flutter/material.dart';
import '../Components/text_field.dart';
import '../Components/custom_action_button.dart';

class EditUserPage extends StatefulWidget {
  const EditUserPage({super.key});

  @override
  State<EditUserPage> createState() => _EditUserPageState();
}

class _EditUserPageState extends State<EditUserPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 600;

    final content = Padding(
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 8 : 8,
        horizontal: isMobile ? 24 : 24,
      ),
      child: Column(
        children: [
          SizedBox(height: isMobile ? 8 : 16),

          Align(
            alignment: Alignment.center,
            child: Text(
              "Update user info",
              style: TextStyle(
                fontFamily: "Mirza",
                fontSize: isMobile ? 36 : 64,
                color: const Color(0xFF1A0C19),
              ),
            ),
          ),

          SizedBox(height: isMobile ? 31 : 20),

          Stack(
            children: [
              Container(
                width: isMobile ? 160 : 214,
                height: isMobile ? 160 : 214,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: const DecorationImage(
                    image: AssetImage('assets/images/userPhoto.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                 child: Center(
                  child: Icon(
                    Icons.camera_alt,
                    color: Colors.white70,
                    size: 60,
                  ),
                ),
              ),
              Positioned(
                right: isMobile ? 2 : 6,
                bottom: isMobile ? 2 : 6,
                child: Container(
                  width: isMobile ? 30 : 42,
                  height: isMobile ? 30 : 42,
                  decoration: const BoxDecoration(
                    color: Color(0xFF7A4E65),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.edit,
                    color: const Color(0xFFFADCD4),
                    size: isMobile ? 16 : 22,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: isMobile ? 45 : 55),

          const CustomTextField(
            labelText: "Username",
            initialText: "Enter your name",
          ),

          SizedBox(height: isMobile ? 28 : 30),

          const CustomTextField(
            labelText: "Password",
            initialText: "Enter your password",
            isObscure: true,
          ),

          SizedBox(height: isMobile ? 54 : 30),

          CustomActionButton(
            label: "Update info",
            isPrimary: true,
            onTap: () {},
          ),

          SizedBox(height: isMobile ? 30 : 57),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFFADCD4),
      
      appBar: AppBar(
        backgroundColor: const Color(0xFFFADCD4),
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Padding(
          padding: EdgeInsets.only(left: isMobile ? 12 : 0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: isMobile ? 40 : 62,
              height: isMobile ? 40 : 62,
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
      ),
      body: SingleChildScrollView(child: content),
    );
  }
}
