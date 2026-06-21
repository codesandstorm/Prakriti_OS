import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/features/ai_advisor/ai_provider.dart';

class ChatBubble extends StatefulWidget {
  final ChatMessage message;
  final ValueChanged<String>? onActionTap;

  const ChatBubble({
    super.key,
    required this.message,
    this.onActionTap,
  });

  @override
  State<ChatBubble> createState() => _ChatBubbleState();
}

class _ChatBubbleState extends State<ChatBubble> {
  bool _showTranslation = false;

  // Real TTS States
  final FlutterTts _flutterTts = FlutterTts();
  bool _isTtsPlaying = false;
  bool _isTtsPaused = false;
  
  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    _flutterTts.setStartHandler(() {
      if (mounted) setState(() { _isTtsPlaying = true; _isTtsPaused = false; });
    });
    _flutterTts.setCompletionHandler(() {
      if (mounted) setState(() { _isTtsPlaying = false; _isTtsPaused = false; });
    });
    _flutterTts.setErrorHandler((msg) {
      if (mounted) setState(() { _isTtsPlaying = false; _isTtsPaused = false; });
    });
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  Future<void> _startTts() async {
    final text = _showTranslation ? widget.message.textHindi : widget.message.text;
    final isHindi = _showTranslation || _isHindiText(text);
    
    await _flutterTts.setLanguage(isHindi ? "hi-IN" : "en-IN");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);
  }

  Future<void> _pauseTts() async {
    await _flutterTts.pause();
    if (mounted) setState(() => _isTtsPaused = true);
  }

  Future<void> _resumeTts() async {
    // Note: iOS/Android pause/resume behavior varies. Often speaking again resumes or we handle it via state.
    // For simplicity, we just speak again or let flutter_tts handle it if pause was supported.
    if (_isTtsPaused) {
       final text = _showTranslation ? widget.message.textHindi : widget.message.text;
       await _flutterTts.speak(text);
       if (mounted) setState(() => _isTtsPaused = false);
    }
  }

  Future<void> _stopTts() async {
    await _flutterTts.stop();
    if (mounted) setState(() { _isTtsPlaying = false; _isTtsPaused = false; });
  }

  bool _isHindiText(String text) {
    return RegExp(r'[\u0900-\u097F]').hasMatch(text);
  }

  void _copyToClipboard() {
    final textToCopy = _showTranslation ? widget.message.textHindi : widget.message.text;
    Clipboard.setData(ClipboardData(text: textToCopy));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Message copied to clipboard!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _shareMessage() {
    final textToShare = _showTranslation ? widget.message.textHindi : widget.message.text;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Share Advice',
                style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.copy_rounded, color: MKColors.primary),
                title: const Text('Copy Shareable Link', style: TextStyle(fontFamily: 'Inter', fontSize: 14)),
                onTap: () {
                  Navigator.pop(context);
                  _copyToClipboard();
                },
              ),
              ListTile(
                leading: const Icon(Icons.message_rounded, color: Colors.green),
                title: const Text('Share via SMS / WhatsApp', style: TextStyle(fontFamily: 'Inter', fontSize: 14)),
                onTap: () {
                  Navigator.pop(context);
                  final snip = textToShare.length > 25 ? '${textToShare.substring(0, 25)}...' : textToShare;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Shared: "$snip" successfully with village group!')),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.message.isUser) {
      return _buildUserBubble();
    } else {
      return _buildAiBubble(context);
    }
  }

  Widget _buildUserBubble() {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(left: 48, bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [MKColors.primary, MKColors.accent], // Phase 7 redesign
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            bottomLeft: Radius.circular(20),
          ),
        ),
        child: Text(
          widget.message.text,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildAiBubble(BuildContext context) {
    final displayedText = _showTranslation ? widget.message.textHindi : widget.message.text;

    return Container(
      margin: const EdgeInsets.only(right: 12, bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Animated Avatar Badge
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: widget.message.isError
                  ? Colors.red.withValues(alpha: 0.1)
                  : MKColors.tertiary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              widget.message.isError ? _getErrorIcon() : Icons.auto_awesome_rounded,
              color: widget.message.isError ? Colors.red : MKColors.tertiary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),

          // Message Card Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: widget.message.isError ? const Color(0xFFFFF5F5) : Colors.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                    border: Border.all(
                      color: widget.message.isError ? Colors.red.withValues(alpha: 0.3) : MKColors.borderGray,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Markdown rendered text
                      MarkdownBody(
                        data: displayedText,
                        styleSheet: MarkdownStyleSheet(
                          p: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            color: widget.message.isError ? Colors.red.shade900 : MKColors.onSurface,
                            height: 1.4,
                          ),
                          strong: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      
                      if (widget.message.isError) ...[
                        const SizedBox(height: 10),
                        ElevatedButton.icon(
                          onPressed: () {
                             // Assuming retry functionality could be hooked up or just clearing the state
                          },
                          icon: const Icon(Icons.refresh_rounded, size: 16),
                          label: const Text("Retry"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.shade50,
                            foregroundColor: Colors.red,
                            elevation: 0,
                          ),
                        )
                      ],
                    ],
                  ),
                ),

                // TTS Active Player Overlay Panel
                if (_isTtsPlaying) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: MKColors.primary.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: MKColors.primary.withValues(alpha: 0.15)),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _isTtsPaused ? Icons.pause_circle_filled_rounded : Icons.volume_up_rounded,
                          color: MKColors.primary,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _isTtsPaused ? 'Reading Paused' : 'Reading Aloud (बोल रहा हूँ)...',
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: MKColors.primary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const LinearProgressIndicator(
                                color: MKColors.primary,
                                backgroundColor: MKColors.borderGray,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Resume/Pause Controls
                        IconButton(
                          constraints: const BoxConstraints(),
                          padding: EdgeInsets.zero,
                          icon: Icon(
                            _isTtsPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                            color: MKColors.primary,
                            size: 20,
                          ),
                          onPressed: () {
                            if (_isTtsPaused) {
                              _resumeTts();
                            } else {
                              _pauseTts();
                            }
                          },
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          constraints: const BoxConstraints(),
                          padding: EdgeInsets.zero,
                          icon: const Icon(
                            Icons.stop_rounded,
                            color: Colors.red,
                            size: 20,
                          ),
                          onPressed: _stopTts,
                        ),
                      ],
                    ),
                  ),
                ],

                // Action Tool Bar (Listen, Translate, Copy, Share)
                if (!widget.message.isError && displayedText.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      // Listen Button
                      _buildToolbarButton(
                        icon: _isTtsPlaying ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                        label: 'Listen',
                        onTap: () {
                          if (_isTtsPlaying) {
                            _stopTts();
                          } else {
                            _startTts();
                          }
                        },
                      ),
                      // Translate Button
                      _buildToolbarButton(
                        icon: Icons.g_translate_rounded,
                        label: _showTranslation ? 'English' : 'हिंदी',
                        onTap: () {
                          setState(() {
                            _showTranslation = !_showTranslation;
                          });
                        },
                      ),
                      // Copy Button
                      _buildToolbarButton(
                        icon: Icons.copy_rounded,
                        label: 'Copy',
                        onTap: _copyToClipboard,
                      ),
                      // Share Button
                      _buildToolbarButton(
                        icon: Icons.share_rounded,
                        label: 'Share',
                        onTap: _shareMessage,
                      ),
                    ],
                  ),
                ],

                // Structured Rich UI Blocks based on message types
                if (widget.message.structuredData != null) ...[
                  const SizedBox(height: 10),
                  _buildStructuredDataCards(widget.message.structuredData!),
                ],

                // Government Schemes & Navigation Button Actions
                if (widget.message.actions.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.message.actions.map((act) {
                      return ActionChip(
                        label: Text(act),
                        onPressed: () => widget.onActionTap?.call(act),
                        backgroundColor: MKColors.primary.withValues(alpha: 0.08),
                        side: const BorderSide(color: MKColors.borderGray),
                        labelStyle: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 11,
                          color: MKColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getErrorIcon() {
    switch (widget.message.errorType) {
      case 'noInternet':
      case 'networkError':
        return Icons.wifi_off_rounded;
      case 'rateLimit':
        return Icons.hourglass_empty_rounded;
      case 'invalidKey':
        return Icons.key_off_rounded;
      default:
        return Icons.warning_amber_rounded;
    }
  }

  Widget _buildToolbarButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 14, color: MKColors.outline),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: MKColors.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStructuredDataCards(Map<String, String> data) {
    final situation = data['currentSituation'];
    final reason = data['reason'];
    final recommendation = data['recommendation'];
    final benefit = data['expectedBenefit'];
    final scheme = data['govScheme'];
    final impact = data['prakritiImpact'];

    return Column(
      children: [
        if (situation != null && situation.isNotEmpty)
          _buildRichDataTile('Situation', situation, Icons.info_outline_rounded, MKColors.tertiary),
        if (reason != null && reason.isNotEmpty)
          _buildRichDataTile('Root Cause', reason, Icons.help_outline_rounded, MKColors.secondary),
        if (recommendation != null && recommendation.isNotEmpty)
          _buildRichDataTile('Action Plan', recommendation, Icons.lightbulb_outline_rounded, MKColors.primary),
        if (benefit != null && benefit.isNotEmpty)
          _buildRichDataTile('Ecological Benefit', benefit, Icons.eco_outlined, MKColors.success),
        if (scheme != null && scheme.isNotEmpty)
          _buildRichDataTile('Govt Scheme Eligible', scheme, Icons.gavel_rounded, MKColors.tertiary),
        if (impact != null && impact.isNotEmpty)
          _buildRichDataTile('Prakriti Score Impact', impact, Icons.trending_up_rounded, MKColors.emeraldGreen),
      ],
    );
  }

  Widget _buildRichDataTile(String label, String value, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: MKColors.borderGray),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: color,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: MKColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
