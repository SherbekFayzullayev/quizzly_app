import 'package:flutter/material.dart';
import 'package:quizzly_app/screens/home_screen.dart';

void main() {
  runApp(const QuizzlyApp());
}

class QuizzlyApp extends StatelessWidget {
  const QuizzlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quizzly',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}