import 'package:flutter/material.dart';
import '../repositories/libro_repository.dart';
import '../models/libro_model.dart';

class LibroForm extends StatefulWidget {
  const LibroForm({super.key});

  @override
  State<LibroForm> createState() => _LibroFormState();
}

class _LibroFormState extends State<LibroForm> {
  final LibroRepository repo = LibroRepository();

  final TextEditingController tituloCtrl = TextEditingController();
  final TextEditingController autorCtrl = TextEditingController();
  final TextEditingController anioCtrl = TextEditingController();
  final TextEditingController precioCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nuevo Libro")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: tituloCtrl,
              decoration: const InputDecoration(labelText: "Título"),
            ),
            TextField(
              controller: autorCtrl,
              decoration: const InputDecoration(labelText: "Autor"),
            ),
            TextField(
              controller: anioCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Año"),
            ),
            TextField(
              controller: precioCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Precio"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final libro = Libro(
                  titulo: tituloCtrl.text,
                  autor: autorCtrl.text,
                  anio: int.parse(anioCtrl.text),
                  precio: double.parse(precioCtrl.text),
                );

                await repo.create(libro);
                Navigator.pop(context);
              },
              child: const Text("Guardar"),
            ),
          ],
        ),
      ),
    );
  }
}
