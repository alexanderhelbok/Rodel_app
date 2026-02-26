import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const SledApp());
}

class SledApp extends StatelessWidget {
  const SledApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Techified Sleds',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}