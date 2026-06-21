import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';
import 'ai_provider.dart';
import 'widgets/chat_bubble.dart';

class AiAdvisorScreen extends ConsumerStatefulWidget {
  const AiAdvisorScreen({super.key});

  @override
  ConsumerState<AiAdvisorScreen> createState() => _AiAdvisorScreenState();
}

class _AiAdvisorScreenState extends ConsumerState<AiAdvisorScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  // Real Speech-to-Text
  final SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;

  @override
  void initState() {
    super.initState();
    _initSpeech();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final initialQuery = ref.read(aiInitialQueryProvider);
      if (initialQuery != null && initialQuery.isNotEmpty) {
        ref.read(aiInitialQueryProvider.notifier).state = null;
        ref.read(aiChatProvider.notifier).sendMessage(initialQuery);
        _scrollToBottom();
      }
    });
  }

  void _initSpeech() async {
    _speechEnabled = await _speechToText.initialize(
      onError: (e) => print('STT Error: $e'),
      onStatus: (s) => print('STT Status: $s'),
    );
    setState(() {});
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _triggerVoiceInput() async {
    if (!_speechEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Speech recognition is not available or permission denied.')),
      );
      return;
    }

    bool isRecording = true;
    String transcribedText = '';
    String currentLanguage = 'hi_IN'; // Hindi default

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            
            void startListening() async {
              setSheetState(() => isRecording = true);
              await _speechToText.listen(
                onResult: (result) {
                  setSheetState(() {
                    transcribedText = result.recognizedWords;
                    if (result.finalResult) {
                      isRecording = false;
                      Future.delayed(const Duration(milliseconds: 1000), () {
                        if (context.mounted) {
                          Navigator.pop(context);
                          ref.read(aiChatProvider.notifier).sendMessage(transcribedText);
                          _scrollToBottom();
                        }
                      });
                    }
                  });
                },
                localeId: currentLanguage,
              );
            }

            void stopListening() async {
              await _speechToText.stop();
              setSheetState(() => isRecording = false);
            }
            
            // Auto-start on sheet open if not already listening
            if (!_speechToText.isListening && isRecording) {
              startListening();
            }

            return Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 32,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Grab Handle
                  Container(
                    width: 48,
                    height: 5,
                    decoration: BoxDecoration(
                      color: MKColors.borderGray,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Prakriti Voice Assistant',
                        style: TextStyle(
                          fontFamily: 'Hanken Grotesk',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: MKColors.onSurface,
                        ),
                      ),
                      // Language Switcher
                      Container(
                        decoration: BoxDecoration(
                          color: MKColors.background,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: MKColors.borderGray),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GestureDetector(
                              onTap: () async {
                                await _speechToText.stop();
                                setSheetState(() {
                                  currentLanguage = 'hi_IN';
                                  transcribedText = '';
                                  startListening();
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: currentLanguage == 'hi_IN' ? MKColors.primary : Colors.transparent,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: Text(
                                  'हिंदी',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: currentLanguage == 'hi_IN' ? Colors.white : MKColors.outline,
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () async {
                                await _speechToText.stop();
                                setSheetState(() {
                                  currentLanguage = 'en_IN';
                                  transcribedText = '';
                                  startListening();
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: currentLanguage == 'en_IN' ? MKColors.primary : Colors.transparent,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: Text(
                                  'English',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: currentLanguage == 'en_IN' ? Colors.white : MKColors.outline,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Active Recording UI
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(8, (idx) {
                      final h = (idx == 0 || idx == 7) ? 12.0 : (idx == 1 || idx == 6 ? 24.0 : 38.0);
                      final isActive = isRecording;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: 6,
                        height: isActive ? h : 6.0,
                        decoration: BoxDecoration(
                          color: idx % 2 == 0 ? MKColors.primary : MKColors.secondary,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),

                  // Transcription Panel
                  Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(minHeight: 100),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: MKColors.background,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: MKColors.borderGray),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              isRecording ? 'Listening...' : 'Speech Completed',
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: MKColors.outline,
                              ),
                            ),
                            if (isRecording)
                              const Icon(Icons.lens, color: Colors.red, size: 8).animate(onPlay: (c) => c.repeat(reverse: true)).fade(duration: 500.ms),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          transcribedText.isEmpty ? (currentLanguage == 'hi_IN' ? 'बोलना शुरू करें...' : 'Start speaking...') : transcribedText,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: transcribedText.isEmpty ? MKColors.outline : MKColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            stopListening();
                            _messageController.text = transcribedText;
                            Navigator.pop(context);
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: MKColors.primary),
                            foregroundColor: MKColors.primary,
                            minimumSize: const Size(0, 52),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          child: const Text('Edit Text'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            stopListening();
                            Navigator.pop(context);
                            if (transcribedText.isNotEmpty) {
                              ref.read(aiChatProvider.notifier).sendMessage(transcribedText);
                              _scrollToBottom();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: MKColors.primary,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(0, 52),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 0,
                          ),
                          child: const Text('Send Message'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    ).then((_) {
      _speechToText.stop();
    });
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(aiChatProvider);
    final selectedLand = ref.watch(selectedLandProvider);
    final ownerName = selectedLand?.ownerName ?? 'Ramkishan';

    return Scaffold(
      backgroundColor: MKColors.background,
      appBar: AppBar(
        backgroundColor: MKColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ENVIRONMENTAL INTELLIGENCE',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
                color: MKColors.primary.withValues(alpha: 0.8),
              ),
            ),
            const Text(
              'Prakriti AI Center',
              style: TextStyle(
                fontFamily: 'Hanken Grotesk',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: MKColors.onSurface,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_rounded, color: MKColors.onSurface),
            tooltip: 'Clear History',
            onPressed: () {
              ref.read(aiChatProvider.notifier).reset();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Memory log cleared successfully.')),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Welcome Card (Dynamic based on selected land)
                  _buildWelcomeExperience(ownerName, selectedLand?.prakritiScore ?? 85),
                  const SizedBox(height: 24),

                  // 2. Chat Stream
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: chatState.messages.length,
                    itemBuilder: (context, index) {
                      final msg = chatState.messages[index];
                      return ChatBubble(
                        message: msg,
                        onActionTap: (act) {
                          ref.read(aiChatProvider.notifier).sendMessage(act);
                          _scrollToBottom();
                        },
                      );
                    },
                  ),
                  
                  // 3. Streaming / Typing indicator
                  if (chatState.isTyping) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2, color: MKColors.primary),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Prakriti is analyzing agricultural databases...',
                          style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: MKColors.outline),
                        ).animate(onPlay: (c) => c.repeat(reverse: true)).fade(duration: 800.ms),
                      ],
                    ),
                  ],
                  if (chatState.isStreaming) ...[
                     const SizedBox(height: 12),
                     ChatBubble(
                        message: ChatMessage(
                           text: chatState.streamingText,
                           textHindi: chatState.streamingText,
                           isUser: false,
                        ),
                     ),
                  ]
                ],
              ),
            ),
          ),

          // suggestion actions
          if (!chatState.isTyping && !chatState.isStreaming) _buildSmartActionsDeck(selectedLand?.prakritiScore ?? 85),

          // message entry
          _buildInputBar(chatState),
        ],
      ),
    );
  }

  Widget _buildWelcomeExperience(String ownerName, int score) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2C2420), Color(0xFF1C1410)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Namaste $ownerName 👋',
                  style: const TextStyle(
                    fontFamily: 'Hanken Grotesk',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Your land\'s current Prakriti Score is $score/100. How can I help you improve it today?',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.8),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // glowing avatar icon
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: MKColors.primary.withValues(alpha: 0.2),
              shape: BoxShape.circle,
              border: Border.all(color: MKColors.primary, width: 2),
            ),
            child: const Center(
              child: Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 24),
            ),
          ).animate(onPlay: (controller) => controller.repeat(reverse: true)).scale(
                duration: 1.5.seconds,
                begin: const Offset(1, 1),
                end: const Offset(1.1, 1.1),
              ),
        ],
      ),
    );
  }

  Widget _buildSmartActionsDeck(int score) {
    // Dynamic prompts based on score
    final List<String> prompts = score < 80 
      ? ['How to improve soil carbon?', 'Low water retention advice', 'Apply for compost subsidy']
      : ['Latest Govt Schemes', 'How to claim carbon credits?', 'Weather impact on crops'];

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(vertical: 4),
      color: MKColors.primary,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: prompts.length,
        itemBuilder: (context, index) {
          final prompt = prompts[index];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ActionChip(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              side: BorderSide(color: MKColors.outline.withValues(alpha: 0.2)),
              label: Text(
                prompt,
                style: const TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.bold, color: MKColors.onSurface),
              ),
              onPressed: () {
                ref.read(aiChatProvider.notifier).sendMessage(prompt);
                _scrollToBottom();
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputBar(AiChatState chatState) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: MKColors.primary,
      ),
      child: SafeArea(
        child: Row(
          children: [
            GestureDetector(
              onTap: _triggerVoiceInput,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.mic_none_rounded, color: Colors.white, size: 24),
              ),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: MKColors.borderGray),
                ),
                child: TextField(
                  controller: _messageController,
                  enabled: !chatState.isTyping && !chatState.isStreaming,
                  onSubmitted: (val) {
                    if (val.trim().isNotEmpty) {
                      ref.read(aiChatProvider.notifier).sendMessage(val.trim());
                      _messageController.clear();
                      _scrollToBottom();
                    }
                  },
                  style: const TextStyle(fontFamily: 'Inter', fontSize: 14, color: MKColors.onSurface),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Ask Prakriti AI...',
                    hintStyle: TextStyle(fontFamily: 'Inter', fontSize: 14, color: MKColors.outline),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),

            IconButton(
              icon: Icon(Icons.send_rounded, color: (chatState.isTyping || chatState.isStreaming) ? Colors.white38 : Colors.white),
              onPressed: (chatState.isTyping || chatState.isStreaming) ? null : () {
                final txt = _messageController.text.trim();
                if (txt.isNotEmpty) {
                  ref.read(aiChatProvider.notifier).sendMessage(txt);
                  _messageController.clear();
                  _scrollToBottom();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
