import '../models/autor_model.dart';
import '../services/api_connection.dart';

class AutorRepository {
  final endpoint = "autores";
  final api = ApiConnection();

  // insertar
  Future<AutorModel> create(AutorModel data) async {
    final response = await api.post(endpoint, data.toMap());
    return AutorModel.fromMap(response['autor']);
  }

  // editar
  Future<AutorModel> edit(AutorModel data) async {
    final response = await api.patch("$endpoint/${data.id}", data.toMap());
    return AutorModel.fromMap(response['autor']);
  }

  // eliminar
  Future<int> delete(int id) async {
    return await api.delete("$endpoint/$id");
  }

  // listar
  Future<List<AutorModel>> getAll() async {
    final response = await api.get(endpoint);
    return response.map<AutorModel>((e) => AutorModel.fromMap(e)).toList();
  }
}
