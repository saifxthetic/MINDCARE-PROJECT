import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(MindCareApp());
}

class MindCareApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MindCare',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SplashScreen(),
    );
  }
}