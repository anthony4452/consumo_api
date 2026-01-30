import 'package:flutter/material.dart';

import 'screens/autor/autor_form.dart';
import 'screens/home_screen.dart';
import 'screens/libro/libro_form.dart';
import 'screens/libro/libro_screen.dart';
import 'screens/autor/autor_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),

        // 📚 LIBROS
        '/libros': (context) => const LibroScreen(),
        '/libros/form': (context) => const LibroFormScreen(),

        // ✍️ AUTORES
        '/autores': (context) => const AutorScreen(),
        '/autores/form': (context) => const AutorFormScreen(),
      },
    );
  }
}
