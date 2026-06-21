import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final lessons = [
      _LessonItem(
        title: 'What is Prakriti Score?',
        titleHindi: 'प्रकृति स्कोर क्या है?',
        icon: Icons.eco_rounded,
        iconColor: Colors.green,
        bgGradient: isDark
            ? [const Color(0xFF1E2820), const Color(0xFF141B15)]
            : [const Color(0xFFE8F5E9), const Color(0xFFC8E6C9)],
        content: 'Prakriti Score is a 100-point index measuring the ecological health of your land. It rises when you increase soil carbon, grow border trees, and adopt organic composting, unlocking higher pension and government benefit tiers.',
        contentHindi: 'प्रकृति स्कोर 100 अंकों का एक सूचकांक है जो आपकी भूमि के जैविक स्वास्थ्य को दर्शाता है। मेड़ पर वृक्षारोपण करने और जैविक खेती अपनाने से यह स्कोर बढ़ता है, जिससे अधिक पेंशन और सरकारी योजनाओं का लाभ मिलता है।',
      ),
      _LessonItem(
        title: 'Why is Soil Health Important?',
        titleHindi: 'मिट्टी का स्वास्थ्य क्यों जरूरी है?',
        icon: Icons.science_rounded,
        iconColor: MKColors.accent,
        bgGradient: isDark
            ? [const Color(0xFF1E2820), const Color(0xFF141B15)]
            : [const Color(0xFFE8F5E9), const Color(0xFFC8E6C9)],
        content: 'Healthy soil contains high organic carbon which functions like a sponge: it retains 50% more rainwater, reduces fertilizer dependencies by 30%, prevents erosion, and increases seasonal crop yields by 20% naturally.',
        contentHindi: 'स्वस्थ मिट्टी में उच्च कार्बन होता है जो स्पंज की तरह काम करता है: यह 50% अधिक पानी सोखता है, रासायनिक उर्वरक की खपत 30% घटाता है और फसल की पैदावार को 20% तक प्राकृतिक रूप से बढ़ाता है।',
      ),
      _LessonItem(
        title: 'What is Carbon Offset?',
        titleHindi: 'कार्बन ऑफसेट क्या होता है?',
        icon: Icons.co2_rounded,
        iconColor: Colors.blue,
        bgGradient: isDark
            ? [const Color(0xFF1E242C), const Color(0xFF15191E)]
            : [const Color(0xFFE1F5FE), const Color(0xFFB3E5FC)],
        content: 'Carbon is trapped inside trees and soil organic matter. When you avoid crop burning and instead plant border trees, you prevent carbon from entering the air as pollution. The government translates this captured carbon into Mitti Credits.',
        contentHindi: 'पेड़ और मिट्टी हवा से हानिकारक कार्बन सोखकर उसे संचित रखते हैं। पराली न जलाने और पेड़ लगाने से प्रदूषण रुकता है। इसी रोके गए कार्बन के बदले सरकार आपको नकद में बदलने योग्य मिट्टी क्रेडिट देती है।',
      ),
      _LessonItem(
        title: 'Why Plant Border Trees?',
        titleHindi: 'मेड़ पर वृक्षारोपण क्यों करें?',
        icon: Icons.park_rounded,
        iconColor: Colors.teal,
        bgGradient: isDark
            ? [const Color(0xFF1C2827), const Color(0xFF141C1B)]
            : [const Color(0xFFE0F2F1), const Color(0xFFB2DFDB)],
        content: 'Planting border fruit saplings (Mango, Mahogany) acts as windbreaks to shield crops, controls soil erosion along borders, produces fallen leaves for compost, and pays you surviving incentives without utilizing crop acreage.',
        contentHindi: 'खेत की सीमाओं पर आम या सागौन के पेड़ लगाने से फसल की तेज हवाओं से रक्षा होती है, मेड़ सुरक्षित रहती है, पत्तों से जैविक खाद मिलती है और मुख्य फसल को नुकसान पहुंचाए बिना अतिरिक्त प्रोत्साहन राशि मिलती है।',
      ),
      _LessonItem(
        title: 'How do I Earn Rewards?',
        titleHindi: 'पुरस्कार (मिट्टी क्रेडिट) कैसे पाएं?',
        icon: Icons.monetization_on_rounded,
        iconColor: MKColors.creditGold,
        bgGradient: isDark
            ? [const Color(0xFF2B251A), const Color(0xFF1F1A12)]
            : [const Color(0xFFFFF8E1), const Color(0xFFFFECB3)],
        content: '1. Log ecological actions in the app.\n2. Patwari conducts digital GPS coordinate verification.\n3. National satellites confirm tree survival.\n4. Mitti Credits disburse directly into your linked bank account via DBT.',
        contentHindi: '1. ऐप में पौधे या जैविक खाद की जानकारी दर्ज करें।\n2. पटवारी खेत पर आकर जीपीएस सत्यापन करते हैं।\n3. सैटेलाइट कैमरों द्वारा हरियाली जांची जाती है।\n4. सीधे आपके बैंक खाते में क्रेडिट की प्रोत्साहन राशि DBT द्वारा भेज दी जाती है।',
      ),
    ];

    return Scaffold(
      backgroundColor: MKColors.surface,
      appBar: AppBar(
        backgroundColor: MKColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Learn Mitti Khata (सीखें)',
          style: MKTypography.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg, vertical: MKSpacing.md),
        itemCount: lessons.length,
        itemBuilder: (context, index) {
          final item = lessons[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: MKSpacing.lg),
            child: MKGradientCard(
              colors: item.bgGradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              padding: const EdgeInsets.all(MKSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: item.iconColor.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item.icon,
                          color: item.iconColor,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: MKSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.titleHindi,
                              style: MKTypography.textTheme.labelMedium?.copyWith(
                                color: item.iconColor,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              item.title,
                              style: MKTypography.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: MKSpacing.md),
                  Text(
                    item.content,
                    style: MKTypography.textTheme.bodyMedium?.copyWith(
                      height: 1.35,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: MKSpacing.sm),
                  Text(
                    item.contentHindi,
                    style: MKTypography.textTheme.bodySmall?.copyWith(
                      fontStyle: FontStyle.italic,
                      color: isDark ? Colors.white60 : Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(delay: Duration(milliseconds: index * 80)).slideY(begin: 0.05, end: 0);
        },
      ),
    );
  }
}

class _LessonItem {
  final String title;
  final String titleHindi;
  final IconData icon;
  final Color iconColor;
  final List<Color> bgGradient;
  final String content;
  final String contentHindi;

  const _LessonItem({
    required this.title,
    required this.titleHindi,
    required this.icon,
    required this.iconColor,
    required this.bgGradient,
    required this.content,
    required this.contentHindi,
  });
}
