import 'package:consumo_api/screens/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

import '../../models/libro_model.dart';
import '../../models/autor_model.dart';
import '../../repositories/autor_repository.dart';
import '../../repositories/libro_repository.dart';

class LibroFormScreen extends StatefulWidget {
  const LibroFormScreen({super.key});

  @override
  State<LibroFormScreen> createState() => _LibroFormScreenState();
}

class _LibroFormScreenState extends State<LibroFormScreen> {
  final formKey = GlobalKey<FormState>();

  final tituloController = TextEditingController();
  final anioController = TextEditingController();
  final precioController = TextEditingController();

  LibroModel? librosGlobal;
  List<AutorModel> autores = [];
  int? autorSeleccionado;

  @override
  void initState() {
    super.initState();
    cargarAutores();
  }

  Future<void> cargarAutores() async {
    var autorRepo = AutorRepository();
    autores = await autorRepo.getAll();

    if (librosGlobal != null) {
      autorSeleccionado = librosGlobal!.autorId;
    }

    setState(() {});
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)!.settings.arguments;
    if (args != null) {
      librosGlobal = args as LibroModel;

      tituloController.text = librosGlobal!.titulo;
      anioController.text = librosGlobal!.anio.toString();
      precioController.text = librosGlobal!.precio.toString();

      autorSeleccionado = librosGlobal!.autorId;
    }
  }

  @override
  Widget build(BuildContext context) {
    final esEditar = librosGlobal != null;

    return Scaffold(
      appBar: AppBar(title: Text(esEditar ? "Editar Libro" : "Insertar Libro")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              CustomTextFormField(
                label: "Titulo",
                controller: tituloController,
                requerido: true,
                icon: Icons.title,
              ),

              const SizedBox(height: 15),

              CustomTextFormField(
                label: "Editorial",
                controller: tituloController,
              ),

              const SizedBox(height: 15),

              CustomTextFormField(label: "Hola", controller: tituloController),

              const SizedBox(height: 15),

              CustomTextFormField(label: "Mundo", controller: tituloController),

              const SizedBox(height: 15),

              CustomTextFormField(
                label: "Octavo",
                controller: tituloController,
                numerico: true,
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<int>(
                value: autorSeleccionado,
                items: autores
                    .map(
                      (a) => DropdownMenuItem<int>(
                        value: a.id,
                        child: Text(a.nombre),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    autorSeleccionado = value;
                  });
                },
                validator: (v) => v == null ? 'Seleccione un autor' : null,
                decoration: InputDecoration(
                  labelText: "Selecciona un autor",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: anioController,
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'El año es requerido';
                  if (int.tryParse(v) == null) return 'Debe ser un número';
                  return null;
                },
                decoration: InputDecoration(
                  labelText: "Año",
                  prefixIcon: const Icon(Icons.calendar_today),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: precioController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'El precio es requerido';
                  if (double.tryParse(v) == null) {
                    return 'Debe ser un número válido';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: "Precio",
                  prefixIcon: const Icon(Icons.attach_money),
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
                          final repo = LibroRepository();

                          // Aquí ponemos el id desde el inicio
                          final data = LibroModel(
                            id: librosGlobal?.id,
                            titulo: tituloController.text,
                            autorId: autorSeleccionado!,
                            anio: int.parse(anioController.text),
                            precio: double.parse(precioController.text),
                          );

                          if (esEditar) {
                            await repo.edit(data);
                          } else {
                            await repo.create(data);
                          }

                          Navigator.pop(context, true);
                        }
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("Guardar"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("Cancelar"),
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
