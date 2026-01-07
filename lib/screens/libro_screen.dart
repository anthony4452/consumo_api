import 'package:flutter/material.dart';
import '../repositories/libro_repository.dart';
import '../models/libro_model.dart';
import 'libro_form.dart';

class LibroScreen extends StatefulWidget {
  const LibroScreen({super.key});

  @override
  State<LibroScreen> createState() => _LibroScreenState();
}

class _LibroScreenState extends State<LibroScreen> {
  final LibroRepository repo = LibroRepository();
  List<Libro> libros = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    cargarLibros();
  }

  Future<void> cargarLibros() async {
    final data = await repo.getAll();
    setState(() {
      libros = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Libros")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : libros.isEmpty
          ? const Center(child: Text("No hay libros"))
          : ListView.builder(
              itemCount: libros.length,
              itemBuilder: (context, index) {
                final libro = libros[index];
                return ListTile(
                  title: Text(libro.titulo),
                  subtitle: Text(libro.autor),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await repo.delete(libro.id!);
                      cargarLibros();
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const LibroForm()),
          );
          cargarLibros();
        },
      ),
    );
  }
}
