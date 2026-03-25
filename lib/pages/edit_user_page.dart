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
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Update user info",
              style: TextStyle(
                fontFamily: "Mirza",
                fontSize: 64,
                color: Color(0xFF1A0C19),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: 214,
            height: 214,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              image: const DecorationImage(
                image: AssetImage('assets/images/userPhoto.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: Icon(Icons.camera_alt, color: Colors.white70, size: 60),
            ),
          ),
          const SizedBox(height: 55),
          const CustomTextField(
            labelText: "Username",
            initialText: "Enter your name",
          ),
          const SizedBox(height: 30),
          const CustomTextField(
            labelText: "Email address",
            initialText: "Enter your email",
          ),
          const SizedBox(height: 30),
          CustomActionButton(
            label: "Update info",
            isPrimary: true,
            onTap: () {},
          ),
          const SizedBox(height: 57),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFADCD4),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 62,
              height: 62,
              child: IconButton(
                icon: Image.asset('assets/images/back-button.png'),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
      backgroundColor: const Color(0xFFFADCD4),
      body: SingleChildScrollView(child: content),
    );
  }
}
