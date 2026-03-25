import 'package:flutter/material.dart';
import 'package:flutter_application_1/Pages/profile_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/loading_screen.dart';
import 'Pages/edit_user_page.dart';
import 'pages/detail_page.dart';
import 'pages/home_page.dart';
import 'pages/info_page.dart';
import 'pages/mythology_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        useMaterial3: true,
      ),
      //      home: const LoadingScreen(),
      //      home: const LoginPage(),
      //      home: const RegisterPage(),
      //      home: const HomePage(),
      //      home: const DetailPage(),
      //      home: const InfoPage(),
      //     home: const MythologyPage(),
      //     home: const ProfilePage(),
      //      home: const EditUserPage(),
    );
  }
}
