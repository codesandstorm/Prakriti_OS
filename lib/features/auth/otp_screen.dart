import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/shared/components/buttons/mk_button.dart';
import 'package:mitti_khata/shared/components/forms/mk_text_field.dart';
import 'package:mitti_khata/shared/components/navigation/mk_app_bar.dart';
import 'auth_controller.dart';

/// OTP Verification Screen
/// 6-digit code entry with auto-advance and resend timer.
class OtpScreen extends StatefulWidget {
  final String phone;

  const OtpScreen({super.key, required this.phone});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  String _otp = '';
  bool _isVerifying = false;
  String? _errorMessage;
  int _resendSeconds = 30;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  void _startResendTimer() {
    setState(() {
      _resendSeconds = 30;
      _canResend = false;
    });
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        _resendSeconds--;
        if (_resendSeconds <= 0) _canResend = true;
      });
      return _resendSeconds > 0;
    });
  }

  Future<void> _verify() async {
    if (_otp.length < 6) return;
    setState(() {
      _isVerifying = true;
      _errorMessage = null;
    });

    final auth = context.read<AuthController>();
    final success = await auth.verifyOtp(_otp);

    if (!mounted) return;
    setState(() => _isVerifying = false);

    if (success) {
      context.go(MKRoutes.home);
    } else {
      setState(() {
        _errorMessage = 'Invalid OTP. Please check and try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final maskedPhone = widget.phone.length >= 4
        ? widget.phone.replaceRange(0, widget.phone.length - 4, 'XXXXXX')
        : widget.phone;
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: MKColors.surface,
      appBar: const MKAppBar(title: 'Verify OTP (ओटीपी सत्यापन)', showBackButton: true),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    MKSpacing.xl,
                    MKSpacing.xl,
                    MKSpacing.xl,
                    MKSpacing.xl + bottomPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: MKColors.primaryContainer,
                              borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                            ),
                            child: const Icon(
                              Icons.sms_rounded,
                              color: MKColors.primary,
                              size: 36,
                            ),
                          ),
                          const SizedBox(height: MKSpacing.lg),
                          Text(
                            'OTP Verification (सत्यापन)',
                            style: MKTypography.textTheme.headlineMedium,
                          ),
                          const SizedBox(height: MKSpacing.sm),
                          RichText(
                            text: TextSpan(
                              style: MKTypography.textTheme.bodyLarge?.copyWith(
                                color: MKColors.onSurfaceVariant,
                              ),
                              children: [
                                const TextSpan(text: 'Enter the 6-digit code sent to (आपके मोबाइल नंबर पर भेजा गया 6-अंकों का कोड डालें): '),
                                TextSpan(
                                  text: maskedPhone,
                                  style: const TextStyle(
                                    color: MKColors.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ).animate().fadeIn().slideY(begin: 0.1, end: 0),
          
                      const SizedBox(height: MKSpacing.xxl),
          
                      // OTP Input
                      MKOtpField(
                        onCompleted: (otp) {
                          setState(() => _otp = otp);
                          _verify();
                        },
                        onChanged: (otp) => setState(() => _otp = otp),
                      ).animate().fadeIn(delay: 200.ms),
          
                      // Error
                      if (_errorMessage != null) ...[
                        const SizedBox(height: MKSpacing.md),
                        Container(
                          padding: const EdgeInsets.all(MKSpacing.md),
                          decoration: BoxDecoration(
                            color: MKColors.errorContainer,
                            borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.error_outline_rounded,
                                  color: MKColors.error, size: 18),
                              const SizedBox(width: MKSpacing.sm),
                              Expanded(
                                child: Text(
                                  _errorMessage!,
                                  style: MKTypography.textTheme.bodySmall?.copyWith(
                                    color: MKColors.error,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ).animate().fadeIn().shake(),
                      ],
          
                      const SizedBox(height: MKSpacing.xl),
          
                      // Resend
                      Center(
                        child: _canResend
                            ? MKTextButton(
                                label: 'Resend OTP (ओटीपी दोबारा भेजें)',
                                icon: Icons.refresh_rounded,
                                onPressed: _startResendTimer,
                              )
                            : Text(
                                'Resend in ${_resendSeconds}s (दोबारा भेजने का समय)',
                                style: MKTypography.textTheme.bodyMedium?.copyWith(
                                  color: MKColors.onSurfaceVariant,
                                ),
                              ),
                      ).animate().fadeIn(delay: 400.ms),
          
                      const Spacer(),
                      const SizedBox(height: MKSpacing.xxl),
          
                      // Verify button
                      MKPrimaryButton(
                        label: 'Verify & Continue (आगे बढ़ें)',
                        onPressed: _otp.length == 6 ? _verify : null,
                        isLoading: _isVerifying,
                        icon: Icons.check_rounded,
                      ).animate().fadeIn(delay: 500.ms),
          
                      const SizedBox(height: MKSpacing.md),
          
                      // Demo hint
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: MKSpacing.md,
                            vertical: MKSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: MKColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(MKSpacing.radiusFull),
                          ),
                          child: Text(
                            '💡 For demo: enter any 6 digits (डेमो के लिए कोई भी 6 अंक डालें)',
                            style: MKTypography.textTheme.labelSmall?.copyWith(
                              color: MKColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ).animate().fadeIn(delay: 700.ms),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
