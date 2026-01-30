class AutorModel {
  int? id;
  String nombre;
  String? nacionalidad;
  String? fechaNacimiento;

  AutorModel({
    this.id,
    required this.nombre,
    this.nacionalidad,
    this.fechaNacimiento,
  });

  // GET
  factory AutorModel.fromMap(Map<String, dynamic> data) {
    return AutorModel(
      id: data['id'],
      nombre: data['nombre'],
      nacionalidad: data['nacionalidad'],
      fechaNacimiento: data['fecha_nacimiento'],
    );
  }

  // POST / PATCH
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "nombre": nombre,
      "nacionalidad": nacionalidad,
      "fecha_nacimiento": fechaNacimiento,
    };
  }
}
