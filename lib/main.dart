import 'package:flutter/material.dart';
import 'screens/race_screen.dart';

void main() {
  runApp(const F1TrackerApp());
}

class F1TrackerApp extends StatelessWidget {
  const F1TrackerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'F1 Tracker',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF2E3239),
        primaryColor: Colors.red,
      ),
      home: const RaceScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
