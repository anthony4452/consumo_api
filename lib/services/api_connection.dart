import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiConnection {
  static const String baseUrl = "http://172.16.81.45:8000/api/";

  Future<dynamic> get(String endpoint) async {
    final response = await http.get(
      Uri.parse(baseUrl + endpoint),
      headers: {'Accept': 'application/json'},
    );

    return json.decode(response.body);
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse(baseUrl + endpoint),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode(data),
    );

    return json.decode(response.body);
  }

  Future<dynamic> put(String endpoint, Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse(baseUrl + endpoint),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode(data),
    );

    return json.decode(response.body);
  }

  Future<int> delete(String endpoint) async {
    final response = await http.delete(
      Uri.parse(baseUrl + endpoint),
      headers: {'Accept': 'application/json'},
    );

    return response.statusCode;
  }
}
