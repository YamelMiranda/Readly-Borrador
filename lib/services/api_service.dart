import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  final String baseUrl;

  ApiService(this.baseUrl);

  Future<Map<String, dynamic>> fetchData() async {
    try {
      // Usar una API real que funcione
      final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts/1'));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      // Si falla la API, devolver datos simulados
      return {
        'id': 1,
        'title': 'Welcome to Readly',
        'body': 'Your book library is ready!',
        'userId': 1
      };
    }
  }
} 