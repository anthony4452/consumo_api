import '../models/libro_model.dart';
import '../services/api_connection.dart';

class LibroRepository {
  final endpoint = "libros";
  final api = ApiConnection();

  // insertar
  Future<LibroModel> create(LibroModel data) async {
    final response = await api.post(endpoint, data.toMap());
    return LibroModel.fromMap(response['libro']);
  }

  // editar
  Future<LibroModel> edit(LibroModel data) async {
    final response = await api.patch("$endpoint/${data.id}", data.toMap());
    return LibroModel.fromMap(response['libro']);
  }

  // eliminar
  Future<int> delete(int id) async {
    return await api.delete("$endpoint/$id");
  }

  // listar
  Future<List<LibroModel>> getAll() async {
    final response = await api.get(endpoint);
    return response.map<LibroModel>((e) => LibroModel.fromMap(e)).toList();
  }
}
