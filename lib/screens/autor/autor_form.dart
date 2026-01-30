import 'package:flutter/material.dart';

import '../../models/autor_model.dart';
import '../../repositories/autor_repository.dart';

class AutorFormScreen extends StatefulWidget {
  const AutorFormScreen({super.key});

  @override
  State<AutorFormScreen> createState() => _AutorFormScreenState();
}

class _AutorFormScreenState extends State<AutorFormScreen> {
  final formKey = GlobalKey<FormState>();

  final nombreController = TextEditingController();
  final nacionalidadController = TextEditingController();
  final fechaController = TextEditingController();

  AutorModel? autor;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)!.settings.arguments;
    if (args != null) {
      autor = args as AutorModel;

      nombreController.text = autor!.nombre;
      nacionalidadController.text = autor!.nacionalidad ?? '';
      fechaController.text = autor!.fechaNacimiento ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final esEditar = autor != null;

    return Scaffold(
      appBar: AppBar(title: Text(esEditar ? "Editar Autor" : "Insertar Autor")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nombreController,
                validator: (v) =>
                    v == null || v.isEmpty ? 'El nombre es requerido' : null,
                decoration: InputDecoration(
                  labelText: "Nombre",
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: nacionalidadController,
                decoration: InputDecoration(
                  labelText: "Nacionalidad",
                  prefixIcon: const Icon(Icons.flag),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: fechaController,
                decoration: InputDecoration(
                  labelText: "Fecha de nacimiento (YYYY-MM-DD)",
                  prefixIcon: const Icon(Icons.calendar_today),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          final repo = AutorRepository();

                          final data = AutorModel(
                            nombre: nombreController.text,
                            nacionalidad: nacionalidadController.text.isEmpty
                                ? null
                                : nacionalidadController.text,
                            fechaNacimiento: fechaController.text.isEmpty
                                ? null
                                : fechaController.text,
                          );

                          if (esEditar) {
                            data.id = autor!.id;
                            await repo.edit(data);
                          } else {
                            await repo.create(data);
                          }

                          Navigator.pop(context);
                        }
                      },
                      child: const Text("Guardar"),
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancelar"),
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
