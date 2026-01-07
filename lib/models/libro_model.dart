class Libro {
  int? id;
  String titulo;
  String autor;
  int anio;
  double precio;

  Libro({
    this.id,
    required this.titulo,
    required this.autor,
    required this.anio,
    required this.precio,
  });

  factory Libro.fromMap(Map<String, dynamic> map) {
    return Libro(
      id: map['id'],
      titulo: map['titulo'],
      autor: map['autor'],
      anio: map['anio'],
      precio: double.parse(map['precio'].toString()),
    );
  }

  Map<String, dynamic> toMap() {
    return {'titulo': titulo, 'autor': autor, 'anio': anio, 'precio': precio};
  }
}
