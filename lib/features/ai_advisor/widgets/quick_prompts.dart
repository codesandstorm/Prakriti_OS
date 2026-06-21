import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';

class QuickPrompts extends StatelessWidget {
  final List<String> prompts;
  final ValueChanged<String> onTap;

  const QuickPrompts({
    super.key,
    required this.prompts,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg),
        itemCount: prompts.length,
        itemBuilder: (context, index) {
          final prompt = prompts[index];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ActionChip(
              backgroundColor: MKColors.primaryContainer.withValues(alpha: 0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
              ),
              side: BorderSide(color: MKColors.primary.withValues(alpha: 0.12)),
              label: Text(
                prompt,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
              ),
              onPressed: () => onTap(prompt),
            ),
          );
        },
      ),
    );
  }
}
