import 'package:flutter/foundation.dart';
import 'package:quiz_app/models/phase_model.dart';
import 'package:quiz_app/services/quiz_service.dart';

class QuizProvider with ChangeNotifier {
  List<Phase> _phases = [];
  bool _isLoading = false;
  String? _error;

  List<Phase> get phases => _phases;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadPhases() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await QuizService.getPhases();
      
      if (response['success'] == true) {
        final phasesData = response['phases'] as List;
        _phases = phasesData.map((data) => Phase.fromJson(data)).toList();
        _error = null;
      } else {
        _error = response['message'] ?? 'Erreur de chargement';
      }
    } catch (e) {
      _error = 'Erreur de connexion: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}