import 'package:flutter/material.dart';
import '../../models/libro_model.dart';
import '../../repositories/libro_repository.dart';

class LibroScreen extends StatefulWidget {
  const LibroScreen({super.key});

  @override
  State<LibroScreen> createState() => _LibroScreenState();
}

class _LibroScreenState extends State<LibroScreen> {
  final LibroRepository repo = LibroRepository();
  List<LibroModel> libros = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarLibros();
  }

  Future<void> cargarLibros() async {
    setState(() => cargando = true);
    libros = await repo.getAll();
    setState(() => cargando = false);
  }

  void eliminarLibro(int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Eliminar Libro"),
        content: const Text("¿Deseas eliminar este libro?"),
        actions: [
          TextButton(
            onPressed: () async {
              await repo.delete(id);
              Navigator.pop(context);
              cargarLibros();
            },
            child: const Text("Si"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("No"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Listado de Libros")),
      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : libros.isEmpty
          ? const Center(child: Text("No existen libros"))
          : ListView.builder(
              itemCount: libros.length,
              itemBuilder: (context, i) {
                final libro = libros[i];
                return Card(
                  child: ListTile(
                    title: Text(libro.titulo),
                    subtitle: Text(libro.autor?.nombre ?? 'Sin autor'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            await Navigator.pushNamed(
                              context,
                              '/libros/form',
                              arguments: libro,
                            );
                            cargarLibros();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => eliminarLibro(libro.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, '/libros/form');
          cargarLibros();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
