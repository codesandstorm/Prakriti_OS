import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mitti_khata/core/config/environment_config.dart';

class GeminiApiException implements Exception {
  final String errorCode;
  final String message;

  GeminiApiException(this.errorCode, this.message);

  @override
  String toString() => 'GeminiApiException[$errorCode]: $message';
}

/// AI Client Service for Prakriti AI (now powered by Groq Llama3 for zero rate-limits)
class GeminiService {
  final String _apiKey = EnvironmentConfig.geminiApiKey;

  Future<void> testConnection() async {
    if (_apiKey.isEmpty) {
      throw GeminiApiException('invalidKey', 'API key is not configured.');
    }
    final url = Uri.parse('https://api.groq.com/openai/v1/chat/completions');
    final requestBody = {
      "model": "llama3-70b-8192",
      "messages": [
        {"role": "user", "content": "ping"}
      ]
    };
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 15));
      
      if (response.statusCode != 200) {
        throw GeminiApiException('serverError', 'Server returned ${response.statusCode}');
      }
    } catch (e) {
      if (e is GeminiApiException) rethrow;
      throw GeminiApiException('timeout', 'Connection timed out or failed: $e');
    }
  }

  Future<Map<String, dynamic>> generateAdvice(
    String query, {
    String? landContext,
    List<Map<String, String>> history = const [],
  }) async {
    if (_apiKey.isEmpty) {
      throw GeminiApiException('invalidKey', 'API key is not configured.');
    }

    final url = Uri.parse('https://api.groq.com/openai/v1/chat/completions');

    const systemInstruction = 
      "You are Prakriti AI, an agricultural and environmental assistant created for Indian farmers. "
      "Your responsibility is to provide accurate, practical, easy-to-understand farming guidance. "
      "Always explain technical concepts in simple language. Never use unnecessary scientific jargon. "
      "Always answer in the language used by the farmer (e.g., if asked in Hindi or Hinglish, answer in Hindi). "
      "When information is uncertain, clearly state that additional soil tests or local expert advice may be required. "
      "Focus on sustainable farming, water conservation, soil improvement, government schemes, and environmental protection. "
      "\n\n"
      "You MUST respond ONLY in a valid JSON object with the following keys and no extra formatting or markdown wrappers outside the JSON: "
      "{\n"
      "  \"conversationalResponse\": \"<Full conversational reply in the language used by the farmer. Support rich Markdown, bullet lists, or tables as needed>\",\n"
      "  \"recommendations\": {\n"
      "     \"currentSituation\": \"<Simple summary of current state>\",\n"
      "     \"reason\": \"<Cause/Reason>\",\n"
      "     \"recommendation\": \"<Specific action advice>\",\n"
      "     \"expectedBenefit\": \"<Expected environmental benefit>\",\n"
      "     \"govScheme\": \"<Relevant government scheme>\",\n"
      "     \"prakritiImpact\": \"<Prakriti score change estimation, e.g. +8 points>\"\n"
      "  }\n"
      "}\n"
      "If some keys in 'recommendations' are not applicable to the query, set them to empty strings.";

    final List<Map<String, dynamic>> messages = [
      {"role": "system", "content": systemInstruction}
    ];

    // Add history (Groq/OpenAI role names: user or assistant)
    for (final turn in history) {
      messages.add({
        "role": turn['role'] == "model" ? "assistant" : "user",
        "content": turn['text']
      });
    }

    // Add user query with context
    String userContent = "";
    if (landContext != null && landContext.isNotEmpty) {
      userContent += "Farmer Land Context:\n$landContext\n\n";
    }
    userContent += "Farmer Query: $query";

    messages.add({
      "role": "user",
      "content": userContent
    });

    final requestBody = {
      "model": "llama3-70b-8192",
      "messages": messages,
      "response_format": {"type": "json_object"},
      "temperature": 0.3
    };

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['choices'] == null || data['choices'].isEmpty) {
           throw GeminiApiException('parseError', 'No candidates found in response.');
        }
        
        final textResponse = data['choices'][0]['message']['content'] as String;
        try {
          return jsonDecode(textResponse.trim());
        } catch (_) {
          // Fallback if not strict JSON
          return {
            "conversationalResponse": textResponse.trim()
          };
        }
      } else if (response.statusCode == 429) {
        throw GeminiApiException('rateLimit', 'Too many requests. Please wait a moment.');
      } else {
        throw GeminiApiException('serverError', 'API server returned status code: ${response.statusCode}');
      }
    } on TimeoutException {
      throw GeminiApiException('timeout', 'Connection to Prakriti AI timed out.');
    } catch (e) {
      if (e is GeminiApiException) rethrow;
      throw GeminiApiException('networkError', 'Failed to connect to Prakriti AI. Check your internet.');
    }
  }
}
