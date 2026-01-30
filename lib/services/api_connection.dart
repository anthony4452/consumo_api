import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiConnection {
  static final ApiConnection instance = ApiConnection.internal();
  factory ApiConnection() => instance;

  ApiConnection.internal();

  final String baseUrl = "http://172.16.81.18:8000/api/";

  // Funcion para metodo GET
  Future<List<dynamic>> get(String servicio) async {
    // http://localhost:8000/api/autores
    final response = await http.get(Uri.parse("$baseUrl$servicio"));
    if (response.statusCode != 200) {
      throw Exception("Error en la consulta ${response.body}");
    }
    return jsonDecode(response.body);
  }

  // Funcion para metodo POST
  Future<dynamic> post(String servicio, Map<String, dynamic> data) async {
    // http://localhost:8000/api/autores
    final response = await http.post(
      Uri.parse("$baseUrl$servicio"),
      body: jsonEncode(data),
      headers: {"Content-Type": "application/json"},
    );
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception("Error en la consulta ${response.body}");
    }
    return jsonDecode(response.body);
  }

  // Funcion para metodo PATCH
  Future<dynamic> patch(String servicio, Map<String, dynamic> data) async {
    // http://localhost:8000/api/autores/1
    final response = await http.patch(
      Uri.parse("$baseUrl$servicio"),
      body: jsonEncode(data),
      headers: {"Content-Type": "application/json"},
    );
    if (response.statusCode != 200) {
      throw Exception("Error en la consulta ${response.body}");
    }
    return jsonDecode(response.body);
  }

  // Funcion para metodo DELETE
  Future<int> delete(String servicio) async {
    // http://localhost:8000/api/autores
    final response = await http.delete(Uri.parse("$baseUrl$servicio"));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception("Error en la consulta ${response.body}");
    }
    return 1;
  }
}
