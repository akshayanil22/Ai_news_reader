import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  /// Replace with your actual Gemini API key
  /// Get your API key from https://aistudio.google.com/api-keys
  static const String _apiKey = 'YOUR_GEMINI_API_KEY_HERE';
  static const String _endpoint =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-3.1-flash-lite:generateContent?key=$_apiKey';

  static Future<String> summarizeText(String inputText) async {
    final body = {
      "contents": [
        {
          "parts": [
            {"text": "Summarize this news article:\n\n$inputText"}
          ]
        }
      ]
    };

    final response = await http.post(
      Uri.parse(_endpoint),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final summary = data['candidates']?[0]?['content']?['parts']?[0]?['text'];
      return summary ?? 'No summary available';
    } else {
      print('Gemini API Error: ${response.body}');
      throw Exception('Failed to generate summary');
    }
  }
}
