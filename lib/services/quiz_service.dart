import 'package:quiz_app/providers/auth_provider.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/services/api_service.dart';

class QuizService {
  static Future<Map<String, dynamic>> getPhases() async {
    return await ApiService.request('phases');
  }

  static Future<Map<String, dynamic>> getThemes(int phaseId) async {
    return await ApiService.request('phases/$phaseId/themes');
  }

  static Future<Map<String, dynamic>> getQuestions(int themeId) async {
    return await ApiService.request('themes/$themeId/questions');
  }

  static Future<Map<String, dynamic>> submitAnswers(List<Map<String, dynamic>> answers) async {
    return await ApiService.request(
      'submit-answers',
      method: 'POST',
      body: {'answers': answers},
    );
  }
}