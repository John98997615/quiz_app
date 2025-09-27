import 'package:quiz_app/models/user_model.dart';
import 'package:quiz_app/services/api_service.dart';

class AuthService {
  // Login avec email - CONNEXION RÉELLE
  static Future<Map<String, dynamic>> login(String email) async {
    try {
      final response = await ApiService.request(
        'login',
        method: 'POST',
        body: {'email': email},
      );

      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Register avec email et nom - INSCRIPTION RÉELLE
  static Future<Map<String, dynamic>> register(
    String email,
    String name,
  ) async {
    try {
      print('=== ENVOI INSCRIPTION ===');
      print('Email: $email');
      print('Name: $name');

      final response = await ApiService.request(
        'register',
        method: 'POST',
        body: {'email': email.trim(), 'name': name.trim()},
      );

      print('=== RÉPONSE INSCRIPTION ===');
      print('Status: ${response['success']}');
      print('Message: ${response['message']}');
      print('Token: ${response['token']}');
      print('========================');

      return response;
    } catch (e) {
      print('=== ERREUR SERVICE ===');
      print(e.toString());
      print('========================');
      rethrow;
    }
  }

  // Récupérer les statistiques utilisateur
  static Future<Map<String, dynamic>> getStatistics(String token) async {
    try {
      final response = await ApiService.request(
        'statistics',
        method: 'GET',
        token: token,
      );

      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Récupérer les phases du quiz
  static Future<Map<String, dynamic>> getPhases(String token) async {
    try {
      final response = await ApiService.request(
        'phases',
        method: 'GET',
        token: token,
      );

      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Déconnexion de l'utilisateur
  static Future<void> logout(String token) async {
    try {
      await ApiService.request('logout', method: 'POST', token: token);
    } catch (e) {
      // Même en cas d'erreur, on ne throw pas pour permettre la déconnexion locale
      print('Warning: Erreur lors de la déconnexion API: $e');
    }
  }

  // Mettre à jour le profil utilisateur
  static Future<Map<String, dynamic>> updateProfile(
    String token, {
    String? name,
    String? email,
  }) async {
    // Ne envoie que les champs qui sont fournis
    final body = <String, dynamic>{};
    if (name != null) body['name'] = name;
    if (email != null) body['email'] = email;

    final response = await ApiService.request(
      'profile',
      method: 'PUT',
      body: body,
      token: token,
    );

    return response;
  }
}
