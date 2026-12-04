import 'package:flutter/material.dart';
import 'halaman/katalog.dart';

void main() => runApp(MainApp());

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sistem Order Food & Drink - Sederhana',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 27, 94, 32),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 27, 94, 32),
          foregroundColor: Colors.white,
        ),
      ),
      home: const Katalog(),
    );
  }
}
