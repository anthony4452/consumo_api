import 'package:flutter/material.dart';
import '../../models/autor_model.dart';
import '../../repositories/autor_repository.dart';

class AutorScreen extends StatefulWidget {
  const AutorScreen({super.key});

  @override
  State<AutorScreen> createState() => _AutorScreenState();
}

class _AutorScreenState extends State<AutorScreen> {
  final AutorRepository repo = AutorRepository();
  List<AutorModel> autores = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarAutores();
  }

  Future<void> cargarAutores() async {
    setState(() => cargando = true);
    autores = await repo.getAll();
    setState(() => cargando = false);
  }

  void eliminarAutor(int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Eliminar Autor"),
        content: const Text("¿Deseas eliminar este autor?"),
        actions: [
          TextButton(
            onPressed: () async {
              await repo.delete(id);
              Navigator.pop(context);
              cargarAutores();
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
      appBar: AppBar(title: const Text("Listado de Autores")),
      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : autores.isEmpty
          ? const Center(child: Text("No existen autores"))
          : ListView.builder(
              itemCount: autores.length,
              itemBuilder: (context, i) {
                final autor = autores[i];
                return Card(
                  child: ListTile(
                    title: Text(autor.nombre),
                    subtitle: Text(autor.nacionalidad ?? 'Sin nacionalidad'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            await Navigator.pushNamed(
                              context,
                              '/autores/form',
                              arguments: autor,
                            );
                            cargarAutores();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => eliminarAutor(autor.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, '/autores/form');
          cargarAutores();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
