import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const DemoAPKApp());
}

class DemoAPKApp extends StatelessWidget {
  const DemoAPKApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo APK Application',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}