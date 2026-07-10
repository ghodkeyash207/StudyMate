import 'package:google_generative_ai/google_generative_ai.dart';
import '../config/gemini_config.dart';

class GeminiService {
  late GenerativeModel _model;
  late ChatSession _chatSession;

  GeminiService() {
    _model = GenerativeModel(
      model: 'gemini-pro',
      apiKey: GeminiConfig.apiKey,
    );
    _initializeChat();
  }

  void _initializeChat() {
    _chatSession = _model.startChat();
  }

  Future<String> sendMessage(String message) async {
    try {
      final response = await _chatSession.sendMessage(Content.text(message));
      if (response.text != null) {
        return response.text!;
      }
      return 'Could not generate response';
    } catch (e) {
      return 'Error: ${e.toString()}';
    }
  }
}