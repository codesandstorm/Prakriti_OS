import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';

class CertificateGeneratorScreen extends StatefulWidget {
  const CertificateGeneratorScreen({super.key});

  @override
  State<CertificateGeneratorScreen> createState() => _CertificateGeneratorScreenState();
}

class _CertificateGeneratorScreenState extends State<CertificateGeneratorScreen> {
  int _selectedCertIndex = 0;

  final List<Map<String, dynamic>> _certs = [
    {
      'title': 'Environmental Passport',
      'titleHindi': 'पर्यावरण पासपोर्ट प्रमाण पत्र',
      'subtitle': 'Certified by Government of Madhya Pradesh',
      'issuer': 'Department of Agriculture & Farmers Welfare, MP',
      'desc': 'This certifies that the farmer has successfully registered and maintained an active Environmental Passport with verified soil carbon indexes.',
      'authority': 'NITI Aayog & MP Govt Initiative',
    },
    {
      'title': 'Mitti Credits Statement',
      'titleHindi': 'मिट्टी क्रेडिट विवरण प्रमाण पत्र',
      'subtitle': 'Verified Ecological Carbon Payout',
      'issuer': 'State DBT Environmental Portal, MP',
      'desc': 'Statement of accumulated Mitti Credits for boundary plantation and soil quality improvements. Direct Benefit Transfer equivalent approved.',
      'authority': 'Direct Benefit Transfer Cell, MP',
    },
    {
      'title': 'Prakriti Pension Recognition',
      'titleHindi': 'प्रकृति पेंशन मान्यता प्रमाण पत्र',
      'subtitle': 'Life-term Ecological Contribution Honor',
      'issuer': 'State Pension Commission & NITI Aayog',
      'desc': 'Recognized for excellent long-term green contributions warranting premium monthly DBT pension allocation upon attaining age milestone.',
      'authority': 'Governor of Madhya Pradesh Approval',
    }
  ];

  @override
  Widget build(BuildContext context) {
    final cert = _certs[_selectedCertIndex];
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
          'Certificate Center (प्रमाण पत्र)',
          style: MKTypography.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg, vertical: MKSpacing.sm),
        child: Column(
          children: [
            // Horizontal selectors
            SizedBox(
              height: 48,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _certs.length,
                itemBuilder: (context, index) {
                  final isSelected = index == _selectedCertIndex;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(_certs[index]['title'] as String),
                      selected: isSelected,
                      onSelected: (_) {
                        setState(() => _selectedCertIndex = index);
                      },
                      selectedColor: MKColors.primaryContainer,
                      labelStyle: TextStyle(
                        color: isSelected ? MKColors.primary : MKColors.onSurface,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                      side: BorderSide.none,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: MKSpacing.lg),

            // High Fidelity Mock Certificate UI Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2C241E) : const Color(0xFFFFFDF9),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark ? const Color(0xFFC0A27B) : const Color(0xFFD4AF37),
                  width: 3,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // MP emblem mock representation
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white24 : Colors.green[800]!.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.account_balance, color: isDark ? Colors.white70 : Colors.green[900], size: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  
                  // Main Certificate Headers
                  Text(
                    'GOVERNMENT OF MADHYA PRADESH',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      color: isDark ? Colors.white60 : Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    cert['issuer'] as String,
                    style: TextStyle(
                      fontSize: 10,
                      color: isDark ? Colors.white38 : Colors.grey[700],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  
                  // Certificate Title
                  Text(
                    cert['titleHindi'] as String,
                    style: const TextStyle(
                      fontSize: 16,
                      color: MKColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'CERTIFICATE OF RECOGNITION',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.amber[300] : const Color(0xFF9E7E1D),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),

                  Text(
                    'This is to proudly certify that farmer Ramkishan Yadav has achieved sustainable boundary carbon score compliance verified via remote satellite sensing.',
                    style: MKTypography.textTheme.bodyMedium?.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    cert['desc'] as String,
                    style: MKTypography.textTheme.bodySmall?.copyWith(height: 1.4),
                    textAlign: TextAlign.center,
                  ),
                  
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 12),
                  
                  // Authority signature line
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Place: Sehore, MP', style: MKTypography.textTheme.labelSmall),
                          Text('Date: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}', style: MKTypography.textTheme.labelSmall),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: MKColors.govGreen.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'VERIFIED SIGNATURE',
                              style: TextStyle(color: MKColors.govGreen, fontSize: 8, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            cert['authority'] as String,
                            style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: MKSpacing.xl),

            // Share & Download Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Successfully shared certificate!')),
                      );
                    },
                    icon: const Icon(Icons.share_rounded),
                    label: const Text('Share'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Downloading certificate as PDF...')),
                      );
                    },
                    icon: const Icon(Icons.download_rounded),
                    label: const Text('Download PDF'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
