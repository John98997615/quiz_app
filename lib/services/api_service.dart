import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // Headers communs
  static Map<String, String> getHeaders(String? token) {
    var headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }

  // Méthode générique pour les requêtes
  static Future<Map<String, dynamic>> request(
    String endpoint, {
    String method = 'GET',
    dynamic body,
    String? token,
  }) async {
    try {
      final url = Uri.parse('$baseUrl/$endpoint');
      final headers = getHeaders(token);

      print('=== REQUÊTE API ===');
      print('URL: $url');
      print('Method: $method');
      print('Headers: $headers');
      print('Body: $body');

      http.Response response;

      switch (method) {
        case 'POST':
          response = await http.post(
            url,
            headers: headers,
            body: body != null ? jsonEncode(body) : null,
          );
          break;
        case 'PUT':
          response = await http.put(
            url,
            headers: headers,
            body: body != null ? jsonEncode(body) : null,
          );
          break;
        case 'DELETE':
          response = await http.delete(url, headers: headers);
          break;
        default:
          response = await http.get(url, headers: headers);
      }

      print('=== RÉPONSE API ===');
      print('Status: ${response.statusCode}');
      print('Body: ${response.body}');

      // ACCEPTE TOUS LES CODES DE SUCCÈS (200, 201, etc.)
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(response.body);
      } else {
        final errorBody = response.body;
        throw Exception('Erreur API: ${response.statusCode} - $errorBody');
      }
    } catch (e) {
      print('=== ERREUR CONNEXION ===');
      print(e.toString());
      throw Exception('Erreur de connexion: $e');
    }
  }
}
