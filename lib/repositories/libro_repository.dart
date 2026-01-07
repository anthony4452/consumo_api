import '../models/libro_model.dart';
import '../services/api_connection.dart';

class LibroRepository {
  final String endpoint = "libros";
  final ApiConnection api = ApiConnection();

  Future<Libro> create(Libro data) async {
    final response = await api.post(endpoint, data.toMap());
    return Libro.fromMap(response);
  }

  Future<Libro> edit(Libro data) async {
    final response = await api.put("$endpoint/${data.id}", data.toMap());
    return Libro.fromMap(response);
  }

  Future<int> delete(int id) async {
    return await api.delete("$endpoint/$id");
  }

  Future<List<Libro>> getAll() async {
    final List response = await api.get(endpoint);
    return response.map((e) => Libro.fromMap(e)).toList();
  }
}
