import 'package:flutter/material.dart';
import 'screens/libro_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Libros App',
      home: const LibroScreen(),
    );
  }
}
