import 'package:flutter/material.dart';
import 'package:navigation/About_us.dart';
import 'package:navigation/Home_Page.dart';
import 'package:navigation/Login_page.dart';
import 'package:navigation/Signup_page.dart';
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: HomePage.id,
      routes:
      {
        HomePage.id : (context)=>HomePage(),
        SignupPage.id : (context) => SignupPage(),
        LoginPage.id : (context) => LoginPage(),
        AboutUs.id : (context) => AboutUs(),
      },
    );
  }
}
