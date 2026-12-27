import 'package:flutter/material.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'custom_splash_screen.dart';
import 'home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Splash Demo',
      debugShowCheckedModeBanner: false,
      home: AnimatedSplashScreen(
        duration: 3000,
        backgroundColor: Colors.blue.shade900,
        splash: Image.asset('assets/images/logo.png', width: 200),
        splashTransition: SplashTransition.fadeTransition,
        nextScreen: const HomeScreen(),
      ),
    );
  }
}
