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

/// Farmer Login Screen
/// Aadhaar / Phone Number authentication flow.
class FarmerLoginScreen extends StatefulWidget {
  const FarmerLoginScreen({super.key});

  @override
  State<FarmerLoginScreen> createState() => _FarmerLoginScreenState();
}

class _FarmerLoginScreenState extends State<FarmerLoginScreen> {
  int _selectedMethod = 0; // 0 = Phone, 1 = Aadhaar
  final _phoneController = TextEditingController();
  final _aadhaarController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _phoneController.dispose();
    _aadhaarController.dispose();
    super.dispose();
  }

  Future<void> _proceed() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = context.read<AuthController>();
    final phone = _selectedMethod == 0
        ? _phoneController.text.trim()
        : _aadhaarController.text.trim();

    await auth.farmerLoginWithPhone(phone);

    if (mounted) {
      context.push('${MKRoutes.otp}?phone=$phone');
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: MKColors.surface,
      appBar: const MKAppBar(
        title: 'Farmer Login',
        showBackButton: true,
      ),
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
            // ── Header ──
            _FarmerHeader().animate().fadeIn().slideY(begin: 0.1, end: 0),

            const SizedBox(height: MKSpacing.xxl),

            // ── Method Toggle ──
            _MethodToggle(
              selected: _selectedMethod,
              onChanged: (v) => setState(() => _selectedMethod = v),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: MKSpacing.xl),

            // ── Input ──
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _selectedMethod == 0
                  ? MKTextField(
                      key: const ValueKey('phone'),
                      label: 'Mobile Number',
                      hint: '10-digit mobile number',
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      prefixIcon: Icons.phone_rounded,
                      maxLength: 10,
                      textInputAction: TextInputAction.done,
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Enter phone number';
                        if (v.length < 10) return 'Enter valid 10-digit number';
                        return null;
                      },
                    )
                  : MKTextField(
                      key: const ValueKey('aadhaar'),
                      label: 'Aadhaar Number',
                      hint: '12-digit Aadhaar number',
                      controller: _aadhaarController,
                      keyboardType: TextInputType.number,
                      prefixIcon: Icons.credit_card_rounded,
                      maxLength: 12,
                      textInputAction: TextInputAction.done,
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Enter Aadhaar number';
                        if (v.length < 12) return 'Enter valid 12-digit Aadhaar';
                        return null;
                      },
                    ),
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: MKSpacing.md),

            // ── Privacy Note ──
            _PrivacyNote().animate().fadeIn(delay: 400.ms),

            const SizedBox(height: MKSpacing.xxl),

            // ── Submit ──
            MKPrimaryButton(
              label: 'Send OTP',
              onPressed: _proceed,
              isLoading: auth.isLoading,
              icon: Icons.send_rounded,
            ).animate().fadeIn(delay: 500.ms),

            const SizedBox(height: MKSpacing.md),

            // ── Help ──
            Center(
              child: MKTextButton(
                label: 'Need Help?',
                icon: Icons.help_outline_rounded,
                onPressed: () {},
              ),
            ).animate().fadeIn(delay: 600.ms),
          ],
        ),
      ),
    );
  }
}

class _FarmerHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [MKColors.primary, Color(0xFFB87D5A)],
            ),
            borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
          ),
          child: const Icon(
            Icons.agriculture_rounded,
            color: MKColors.onPrimary,
            size: 36,
          ),
        ),
        const SizedBox(height: MKSpacing.lg),
        Text(
          'किसान लॉगिन',
          style: MKTypography.textTheme.titleMedium?.copyWith(
            color: MKColors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: MKSpacing.xs),
        Text(
          'Farmer Login',
          style: MKTypography.textTheme.headlineMedium,
        ),
        const SizedBox(height: MKSpacing.sm),
        Text(
          'Enter your phone number or Aadhaar to receive a verification code.',
          style: MKTypography.textTheme.bodyLarge?.copyWith(
            color: MKColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _MethodToggle extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;

  const _MethodToggle({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: MKColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          _ToggleItem(
            label: 'Phone',
            icon: Icons.phone_rounded,
            isSelected: selected == 0,
            onTap: () => onChanged(0),
          ),
          _ToggleItem(
            label: 'Aadhaar',
            icon: Icons.credit_card_rounded,
            isSelected: selected == 1,
            onTap: () => onChanged(1),
          ),
        ],
      ),
    );
  }
}

class _ToggleItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ToggleItem({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: MKSpacing.sm),
          decoration: BoxDecoration(
            color: isSelected ? MKColors.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: MKColors.shadow.withValues(alpha: 0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: isSelected
                    ? MKColors.primary
                    : MKColors.onSurfaceVariant,
              ),
              const SizedBox(width: MKSpacing.xs),
              Text(
                label,
                style: MKTypography.textTheme.labelLarge?.copyWith(
                  color: isSelected
                      ? MKColors.primary
                      : MKColors.onSurfaceVariant,
                  fontWeight:
                      isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrivacyNote extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(MKSpacing.md),
      decoration: BoxDecoration(
        color: MKColors.secondaryContainer.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
        border: Border.all(
          color: MKColors.secondary.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.shield_rounded,
            size: 20,
            color: MKColors.secondary,
          ),
          const SizedBox(width: MKSpacing.sm),
          Expanded(
            child: Text(
              'Your data is safe. We only verify your identity. '
              'आपका डेटा सुरक्षित है।',
              style: MKTypography.textTheme.bodySmall?.copyWith(
                color: MKColors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
