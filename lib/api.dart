import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<dynamic>> fetchUsers() async {
  final uri = Uri.parse('https://jsonplaceholder.typicode.com/users');
  final res = await http.get(uri);

  if (res.statusCode == 200) {
    final data = jsonDecode(res.body);
    if (data is List) return data;
    throw const FormatException('La respuesta no es una lista');
  } else {
    throw Exception('Error HTTP ${res.statusCode}');
  }
}
