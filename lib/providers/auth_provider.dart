import 'package:flutter/foundation.dart';
import 'package:quiz_app/models/user_model.dart';
import 'package:quiz_app/services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Login avec gestion d'état avancée
  Future<bool> login(String email) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await AuthService.login(email);

      if (response['success'] == true) {
        if (response['action'] == 'login') {
          _user = User.fromJson(response['user']);
          _user = User(
            id: _user!.id,
            name: _user!.name,
            email: _user!.email,
            token: response['token'],
          );
          return true;
        } else if (response['action'] == 'register') {
          // Redirection vers l'écran d'inscription
          _error = 'Inscription requise';
          return false;
        }
      }
      _error = response['message'] ?? 'Erreur inconnue';
      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Register avec gestion d'état avancée
  Future<bool> register(String email, String name) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await AuthService.register(email, name);

      print('=== RÉPONSE INSCRIPTION ===');
      print('Succès: ${response['success']}');
      print('Message: ${response['message']}');
      print('Erreurs: ${response['errors']}');
      print('Data: ${response['data']}');
      print('========================');

      if (response['success'] == true) {
        _user = User.fromJson(response['user']);
        _user = User(
          id: _user!.id,
          name: _user!.name,
          email: _user!.email,
          token: response['token'],
        );
        return true;
      }

      // Affiche les erreurs de validation détaillées
      if (response['errors'] != null) {
        final errors = response['errors'] as Map<String, dynamic>;
        _error = errors.entries
            .map((e) => '${e.key}: ${e.value.join(", ")}')
            .join('\n');
      } else {
        _error = response['message'] ?? 'Erreur lors de l\'inscription';
      }

      return false;
    } catch (e) {
      print('=== ERREUR INSCRIPTION ===');
      print(e.toString());
      print('========================');
      _error = 'Erreur: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Déconnexion
  Future<void> logout() async {
    try {
      final token = _user?.token;

      if (token != null) {
        await AuthService.logout(token);
      }

      // Réinitialise l'état local
      _user = null;
      _error = null;
      notifyListeners();

      print('✅ Déconnexion réussie');
    } catch (e) {
      print('❌ Erreur déconnexion: $e');
      // Même en cas d'erreur, on nettoie l'état local
      _user = null;
      _error = null;
      notifyListeners();
    }
  }

  Future<void> simpleLogout() async {
    _user = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Met à jour le profil utilisateur
  Future<bool> updateProfile({String? name, String? email}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      if (_user == null || _user!.token == null) {
        throw Exception('Utilisateur non authentifié');
      }

      final response = await AuthService.updateProfile(
        _user!.token!,
        name: name,
        email: email,
      );

      if (response['success'] == true) {
        // Met à jour l'utilisateur local avec les nouvelles données
        _user = User.fromJson(response['user']);
        _user = User(
          id: _user!.id,
          name: _user!.name,
          email: _user!.email,
          token: _user!.token, // Garde le même token
        );

        _error = null;
        notifyListeners();
        return true;
      }

      _error = response['message'] ?? 'Erreur lors de la mise à jour';
      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
