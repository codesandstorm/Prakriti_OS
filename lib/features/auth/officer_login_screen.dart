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

/// Officer Login Screen
/// Department Officer ID + PIN authentication.
class OfficerLoginScreen extends StatefulWidget {
  const OfficerLoginScreen({super.key});

  @override
  State<OfficerLoginScreen> createState() => _OfficerLoginScreenState();
}

class _OfficerLoginScreenState extends State<OfficerLoginScreen> {
  final _officerIdController = TextEditingController();
  final _pinController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscurePin = true;
  String? _errorMessage;

  @override
  void dispose() {
    _officerIdController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _errorMessage = null);

    final auth = context.read<AuthController>();
    final success = await auth.officerLogin(
      officerId: _officerIdController.text.trim(),
      pin: _pinController.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      context.go(MKRoutes.home);
    } else {
      setState(() {
        _errorMessage =
            'Invalid Officer ID or PIN. Please check and try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: MKColors.surface,
      appBar: const MKAppBar(title: 'Officer Login', showBackButton: true),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            MKSpacing.md,
            MKSpacing.xl,
            MKSpacing.md,
            MKSpacing.xl + bottomPadding,
          ),
          children: [
            // Header
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
                    ),
                    borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                  ),
                  child: const Icon(
                    Icons.badge_rounded,
                    color: Colors.white,
                    size: 36,
                  ),
                ),
                const SizedBox(height: MKSpacing.lg),
                Text(
                  'कृषि अधिकारी लॉगिन',
                  style: MKTypography.textTheme.titleMedium?.copyWith(
                    color: MKColors.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: MKSpacing.xs),
                Text(
                  'Agriculture Officer',
                  style: MKTypography.textTheme.headlineMedium,
                ),
                const SizedBox(height: MKSpacing.sm),
                Text(
                  'Enter your government-issued Officer ID and department PIN.',
                  style: MKTypography.textTheme.bodyLarge?.copyWith(
                    color: MKColors.onSurfaceVariant,
                  ),
                ),
              ],
            ).animate().fadeIn().slideY(begin: 0.1, end: 0),

            const SizedBox(height: MKSpacing.xxl),

            // Officer ID
            MKTextField(
              label: 'Officer ID',
              hint: 'e.g. MP/HAR/AGR/001',
              controller: _officerIdController,
              prefixIcon: Icons.badge_rounded,
              keyboardType: TextInputType.text,
              validator: (v) {
                if (v == null || v.isEmpty) return 'Enter Officer ID';
                return null;
              },
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: MKSpacing.md),

            // PIN
            MKTextField(
              label: 'Department PIN',
              hint: '4–6 digit PIN',
              controller: _pinController,
              prefixIcon: Icons.lock_rounded,
              obscureText: _obscurePin,
              keyboardType: TextInputType.number,
              maxLength: 6,
              suffix: IconButton(
                icon: Icon(
                  _obscurePin ? Icons.visibility_rounded : Icons.visibility_off_rounded,
                  size: 20,
                ),
                onPressed: () => setState(() => _obscurePin = !_obscurePin),
              ),
              textInputAction: TextInputAction.done,
              validator: (v) {
                if (v == null || v.isEmpty) return 'Enter PIN';
                if (v.length < 4) return 'PIN must be at least 4 digits';
                return null;
              },
            ).animate().fadeIn(delay: 300.ms),

            // Error message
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
                        color: MKColors.error, size: 20),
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

            const SizedBox(height: MKSpacing.xxl),

            MKPrimaryButton(
              label: 'Login',
              onPressed: _login,
              isLoading: auth.isLoading,
              icon: Icons.login_rounded,
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: MKSpacing.md),

            Center(
              child: MKTextButton(
                label: 'Forgot PIN? Contact IT Helpdesk',
                onPressed: () {},
              ),
            ).animate().fadeIn(delay: 500.ms),

            const SizedBox(height: MKSpacing.xl),

            // Gov credential note
            Container(
              padding: const EdgeInsets.all(MKSpacing.md),
              decoration: BoxDecoration(
                color: MKColors.tertiaryContainer.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        size: 18,
                        color: MKColors.tertiary,
                      ),
                      const SizedBox(width: MKSpacing.sm),
                      Text(
                        'Government Credentials',
                        style: MKTypography.textTheme.labelMedium?.copyWith(
                          color: MKColors.tertiary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: MKSpacing.sm),
                  Text(
                    'Your Officer ID is assigned by your department. '
                    'Contact your Block Agriculture Officer if you haven\'t received it.',
                    style: MKTypography.textTheme.bodySmall?.copyWith(
                      color: MKColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 600.ms),
          ],
        ),
      ),
    );
  }
}
