import 'autor_model.dart';

class LibroModel {
  int? id;
  String titulo;
  int autorId;
  int anio;
  double precio;
  AutorModel? autor;

  LibroModel({
    this.id,
    required this.titulo,
    required this.autorId,
    required this.anio,
    required this.precio,
    this.autor,
  });

  // GET
  factory LibroModel.fromMap(Map<String, dynamic> data) {
    return LibroModel(
      id: data['id'],
      titulo: data['titulo'],
      autorId: data['autor_id'],
      anio: data['anio'],
      precio: double.parse(data['precio'].toString()),
      autor: data['autor'] != null ? AutorModel.fromMap(data['autor']) : null,
    );
  }

  // POST / PATCH
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "titulo": titulo,
      "autor_id": autorId,
      "anio": anio,
      "precio": precio,
    };
  }
}
