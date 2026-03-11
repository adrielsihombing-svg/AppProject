import 'package:flutter/material.dart';
import 'Animate.dart';
import 'Login.dart';
import 'Home_Page.dart';
import 'profil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Apps Project",
      home: const Animate(
        nextPage: 'login',
        animationType: AnimationType.slideUp,
      ),
      debugShowCheckedModeBanner: false,
      routes: <String, WidgetBuilder>{
        "/Home_Page": (BuildContext context) => const Home_Page(),
        "/profile_page": (BuildContext context) => const profil(),
      },
    );
  }
}
