import 'package:flutter/material.dart';
import 'package:islami/views/home_page.dart';
import 'package:islami/views/intro_screens.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Islami',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Color(0xFF202020),
      ),
      home: IntroScreens(),
    );
  }
}
