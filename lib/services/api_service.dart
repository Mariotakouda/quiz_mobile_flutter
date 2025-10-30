import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String token;
  final String baseUrl = 'http://127.0.0.1:8000/api';

  ApiService({required this.token});

  Map<String, String> get headers => {'Authorization': 'Bearer $token', 'Accept': 'application/json'};

  Future<List<dynamic>> getPhases() async {
    final response = await http.get(Uri.parse('$baseUrl/phases'), headers: headers);
    if (response.statusCode == 200) return jsonDecode(response.body)['phases'] ?? [];
    throw Exception('Erreur getPhases: ${response.statusCode}');
  }

  Future<List<dynamic>> getThemes(int phaseId) async {
    final response = await http.get(Uri.parse('$baseUrl/themes?phase_id=$phaseId'), headers: headers);
    if (response.statusCode == 200) return jsonDecode(response.body)['themes'] ?? [];
    throw Exception('Erreur getThemes: ${response.statusCode}');
  }

  Future<List<dynamic>> getQuestions(int themeId) async {
    final response = await http.get(Uri.parse('$baseUrl/questions?theme_id=$themeId'), headers: headers);
    if (response.statusCode == 200) return jsonDecode(response.body)['questions'] ?? [];
    throw Exception('Erreur getQuestions: ${response.statusCode}');
  }
}
