import 'dart:convert';
import 'package:http/http.dart' as http;

class HttpController {
  static const String _baseUrl = 'https://6b0b1359ad1cde812114895c.mockapi.io/users';

  Future<List<Map<String, dynamic>>> getUsers() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
      return data.cast<Map<String, dynamic>>();
    }
    throw Exception('Gagal mengambil data users (${response.statusCode})');
  }

  Future<void> createUsers(String title, String description) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({'title': title, 'description': description}),
    );

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Gagal menambahkan user (${response.statusCode})');
    }
  }
}
