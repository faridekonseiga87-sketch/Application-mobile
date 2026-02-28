import 'package:flutter/material.dart';
import 'package:quiz_app/screen/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz App',
      // On définit HomeScreen comme page de démarrage
      home:const HomeScreen(), 
    );
  }
}