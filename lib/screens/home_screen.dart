import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Biblioteca"),
        backgroundColor: const Color.fromARGB(255, 18, 96, 240),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/libros');
              },
              style: TextButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 2, 0, 134),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
              ),
              child: const Text("Libros", style: TextStyle(fontSize: 28)),
            ),

            const SizedBox(height: 30),

            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/autores');
              },
              style: TextButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 0, 150, 80),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
              ),
              child: const Text("Autores", style: TextStyle(fontSize: 28)),
            ),
          ],
        ),
      ),
    );
  }
}
