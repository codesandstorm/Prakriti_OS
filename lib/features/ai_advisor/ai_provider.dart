import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'gemini_service.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';
import 'package:mitti_khata/core/services/connectivity_service.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class ChatMessage {
  final String text;
  final String textHindi;
  final bool isUser;
  final List<String> actions;
  final Map<String, String>? structuredData;
  final bool isError;
  final String? errorType; // e.g. rateLimit, timeout, noInternet

  const ChatMessage({
    required this.text,
    required this.textHindi,
    required this.isUser,
    this.actions = const [],
    this.structuredData,
    this.isError = false,
    this.errorType,
  });
}

class AiChatState {
  final List<ChatMessage> messages;
  final bool isTyping;
  final bool isStreaming;
  final String streamingText;

  const AiChatState({
    required this.messages,
    required this.isTyping,
    this.isStreaming = false,
    this.streamingText = '',
  });

  AiChatState copyWith({
    List<ChatMessage>? messages,
    bool? isTyping,
    bool? isStreaming,
    String? streamingText,
  }) {
    return AiChatState(
      messages: messages ?? this.messages,
      isTyping: isTyping ?? this.isTyping,
      isStreaming: isStreaming ?? this.isStreaming,
      streamingText: streamingText ?? this.streamingText,
    );
  }
}

class AiChatNotifier extends StateNotifier<AiChatState> {
  final Ref _ref;
  final GeminiService _geminiService = GeminiService();

  AiChatNotifier(this._ref) : super(const AiChatState(
    messages: [
      ChatMessage(
        text: 'Namaste! I am Prakriti AI, your Government Soil & Environmental advisor. Ask me anything about your land health, scores, or crop planning.',
        textHindi: 'नमस्ते! मैं प्रकृति एआई हूं, आपका सरकारी मृदा सलाहकार। मुझसे अपनी जमीन के स्वास्थ्य, स्कोर या फसल योजना के बारे में पूछें।',
        isUser: false,
        actions: ['🌱 Explain my soil report', '🌾 Best crop for this season', '💧 Irrigation advice'],
      )
    ],
    isTyping: false,
  ));

  void reset() {
    state = const AiChatState(
      messages: [
        ChatMessage(
          text: 'Namaste! I am Prakriti AI, your Government Soil & Environmental advisor. Ask me anything about your land health, scores, or crop planning.',
          textHindi: 'नमस्ते! मैं प्रकृति एआई हूं, आपका सरकारी मृदा सलाहकार। मुझसे अपनी जमीन के स्वास्थ्य, स्कोर या फसल योजना के बारे में पूछें।',
          isUser: false,
          actions: ['🌱 Explain my soil report', '🌾 Best crop for this season', '💧 Irrigation advice'],
        )
      ],
      isTyping: false,
    );
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    if (state.isTyping || state.isStreaming) return;
    
    if (text.toLowerCase().contains('reset conversation history') || text.toLowerCase() == 'clear memory') {
      reset();
      return;
    }

    final userMsg = ChatMessage(
      text: text,
      textHindi: text,
      isUser: true,
    );

    state = state.copyWith(
      messages: [...state.messages, userMsg],
      isTyping: true,
    );

    // ── Check Offline Connectivity Status ──
    final connection = _ref.read(connectivityProvider);
    if (connection == MKConnectivityState.workingOffline) {
      _showError('No Internet connection. Please connect to continue.', 'नो इंटरनेट कनेक्शन', 'noInternet');
      return;
    }

    // Get selected land context
    String? landContext;
    try {
      final land = _ref.read(selectedLandProvider);
      if (land != null) {
        // Detailed context
        landContext = "Owner Name: ${land.ownerName}\n"
            "Village: ${land.village}, Block: ${land.block}, District: ${land.district}\n"
            "Land Area: ${land.areaHectares} hectares\n"
            "Current Primary Crop: ${land.primaryCrop}\n"
            "Prakriti Score: ${land.prakritiScore}/100\n"
            "Environmental Status: ${land.environmentalStatus}\n"
            "Soil Parameters:\n"
            " - Soil Type: ${land.soilType}\n"
            " - Organic Carbon: ${land.organicCarbon}%\n"
            " - Nitrogen Level: ${land.nitrogenLevel} kg/ha\n"
            " - Phosphorus Level: ${land.phosphorusLevel} kg/ha\n"
            " - Potassium Level: ${land.potassiumLevel} kg/ha\n"
            " - pH Level: ${land.pHLevel}\n"
            " - Water Retention Index: ${land.waterRetentionIndex}%\n"
            " - Tree Cover: ${land.treeCoverPercentage}%\n"
            "Recent Documents: Aadhaar, Land Deed\n"
            "Carbon Credits: 124 credits\n"
            "Govt Schemes Active: PM-Kisan, Soil Health Card Scheme";
      }
    } catch (_) {}

    // Construct conversation history (up to last 6 messages)
    final List<Map<String, String>> history = [];
    final recentMsgs = state.messages.where((m) => !m.isError).toList();
    final historyLength = recentMsgs.length > 6 ? 6 : recentMsgs.length;
    final historySubset = recentMsgs.sublist(recentMsgs.length - historyLength);
    
    for (final msg in historySubset) {
      if (msg == userMsg) continue; // skip current
      history.add({
        "role": msg.isUser ? "user" : "model",
        "text": msg.text,
      });
    }

    try {
      final response = await _geminiService.generateAdvice(
        text,
        landContext: landContext,
        history: history,
      );

      final String answer = response['conversationalResponse'] ?? 'Generated advice successfully.';
      
      // Parse structured recommendations if present
      Map<String, String>? structuredData;
      if (response['recommendations'] is Map) {
        final Map recs = response['recommendations'];
        structuredData = recs.map((key, value) => MapEntry(key.toString(), value.toString()));
      }

      state = state.copyWith(isTyping: false, isStreaming: true, streamingText: '');

      // Simulate streaming reveal
      final words = answer.split('');
      String currentText = '';
      
      for (int i = 0; i < words.length; i++) {
        await Future.delayed(const Duration(milliseconds: 10)); // FAST typing
        if (!mounted) return;
        currentText += words[i];
        state = state.copyWith(streamingText: currentText);
      }

      final aiMsg = ChatMessage(
        text: answer,
        textHindi: answer,
        isUser: false,
        actions: const ['🌱 Explain my soil report', '🌾 Best crop for this season', '💧 Irrigation advice'],
        structuredData: structuredData,
      );

      state = state.copyWith(
        messages: [...state.messages, aiMsg],
        isStreaming: false,
        streamingText: '',
      );

    } on GeminiApiException catch (e) {
      _showError(e.message, e.message, e.errorCode);
    } catch (e) {
      _showError('Failed to generate advice. Please try again.', 'सलाह उत्पन्न करने में विफल। कृपया पुनः प्रयास करें।', 'unknown');
    }
  }

  void _showError(String text, String textHindi, String errorType) {
    final aiMsg = ChatMessage(
      text: text,
      textHindi: textHindi,
      isUser: false,
      isError: true,
      errorType: errorType,
    );
    state = state.copyWith(
      messages: [...state.messages, aiMsg],
      isTyping: false,
      isStreaming: false,
    );
  }
}

final aiChatProvider = StateNotifierProvider<AiChatNotifier, AiChatState>((ref) {
  return AiChatNotifier(ref);
});

final aiInitialQueryProvider = StateProvider<String?>((ref) => null);
