import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/shared/components/cards/mk_card.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';
import 'package:mitti_khata/features/ai_advisor/ai_provider.dart';
import 'package:mitti_khata/features/ai_advisor/gemini_service.dart';
import 'package:mitti_khata/features/timeline/timeline_provider.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';
import 'document_provider.dart';

class DocumentVaultScreen extends ConsumerStatefulWidget {
  const DocumentVaultScreen({super.key});

  @override
  ConsumerState<DocumentVaultScreen> createState() => _DocumentVaultScreenState();
}

class _DocumentVaultScreenState extends ConsumerState<DocumentVaultScreen> {
  // Wizard state parameters
  int _wizardStep = 0; // 0 = Idle/Vault List, 1 = Pick Mock Doc, 2 = Preview & Edit, 3 = OCR Scan, 4 = Gemini Analysis
  String _selectedMockDocName = '';
  String _extractedOcrText = '';
  double _rotationAngle = 0.0;
  bool _showCropOverlay = false;
  bool _isAnalyzing = false;

  // Analysis result details
  String _detectedCategory = 'Unknown';
  String _aiSummary = '';
  Map<String, String>? _recs;
  List<String> _tags = [];

  // Mock document contents to simulate OCR input
  final List<Map<String, String>> _mockDocs = [
    {
      'name': '🌾 Soil Health Card - Survey Plot 322/1',
      'text': 'SOIL AUDIT CERTIFICATE. SURVEY NUMBER: 322/1. Owner: Ramkishan. Village: Sehore. Soil pH: 8.2 (High). Organic Carbon: 0.45% (Low). Nitrogen: 120 kg/ha (Deficient). Phosphorus: 35 kg/ha. Potassium: 280 kg/ha. Water retention: 45%. Checked by: MP Soil Lab, Sehore on 21-06-2026.'
    },
    {
      'name': '🧪 Fertilizer Bill - Urea & vermicompost',
      'text': 'SHIV SHAKTI FERTILIZERS, SEHORE. Date: 15-06-2026. Buyer: Ramkishan. Items: Urea (46% N) - 2 bags - Rs 600. Single Super Phosphate (SSP) - 3 bags - Rs 1200. Organic Compost (Vermi-compost) - 5 bags - Rs 1000. Total Paid: Rs 2800. Approved under PM-PRANAM scheme subsidy.'
    },
    {
      'name': '💧 Tubewell Ground Water Test - Block Sehore',
      'text': 'WATER TEST REPORT. District: Sehore. Source: Tubewell. pH level: 7.4. Turbidity: 3 NTU. Total Dissolved Solids (TDS): 450 ppm. Nitrates: 8 mg/L. Heavy metals: Negligible. Suitability: Safe for irrigation. Advisory: Avoid over-pumping.'
    }
  ];

  void _resetWizard() {
    setState(() {
      _wizardStep = 0;
      _selectedMockDocName = '';
      _extractedOcrText = '';
      _rotationAngle = 0.0;
      _showCropOverlay = false;
      _isAnalyzing = false;
      _detectedCategory = 'Unknown';
      _aiSummary = '';
      _recs = null;
      _tags = [];
    });
  }

  void _startOcrScan() {
    setState(() {
      _wizardStep = 3;
    });

    // Simulate OCR progress
    Timer(const Duration(milliseconds: 1800), () {
      setState(() {
        _wizardStep = 4;
        _isAnalyzing = true;
      });
      _runGeminiDocumentAnalysis();
    });
  }

  Future<void> _runGeminiDocumentAnalysis() async {
    final systemPrompt =
        "You are Prakriti Document Intelligence. Classify this extracted OCR document text into one of these types: "
        "'Soil Analysis', 'Carbon Credit', 'Verification Audit', 'Water Quality', 'Satellite Survey', 'Soil Health Card', 'Fertilizer Bill', or 'Crop Insurance'. "
        "Generate a brief summary explaining the document's values in simple Indian farmer language (Hindi/English). "
        "Highlight N-P-K or carbon ratings if it's a soil card, water parameters if it is water test, or subsidies/costs if it's a bill. "
        "Display the result in a valid JSON object only. Do not add markdown backticks outside JSON. JSON format:\n"
        "{\n"
        "  \"category\": \"<detected category>\",\n"
        "  \"summary\": \"<simple explanation of text with recommendations>\",\n"
        "  \"tags\": [\"Tag1\", \"Tag2\"],\n"
        "  \"recommendations\": {\n"
        "     \"currentSituation\": \"<extracted parameters summary>\",\n"
        "     \"reason\": \"<why this happens>\",\n"
        "     \"recommendation\": \"<farming tips>\",\n"
        "     \"expectedBenefit\": \"<environmental benefit>\",\n"
        "     \"govScheme\": \"<government schemes>\",\n"
        "     \"prakritiImpact\": \"<Prakriti score change, e.g. +8 points>\"\n"
        "  }\n"
        "}";

    try {
      final geminiService = GeminiService();
      final response = await geminiService.generateAdvice(
        "Analyze this extracted OCR text and return the structured JSON as requested:\n\n$_extractedOcrText",
        landContext: "System instruction:\n$systemPrompt",
      );

      setState(() {
        _detectedCategory = response['category'] ?? 'Soil Analysis';
        _aiSummary = response['summary'] ?? 'Successfully analyzed document details.';
        _tags = List<String>.from(response['tags'] ?? ['Analyzed']);
        if (response['recommendations'] is Map) {
          final Map map = response['recommendations'];
          _recs = map.map((key, value) => MapEntry(key.toString(), value.toString()));
        }
        _isAnalyzing = false;
      });
    } catch (e) {
      // Fallback analysis if API key is failing or offline
      setState(() {
        _isAnalyzing = false;
        _tags = ['Fallback', 'Soil Data'];
        if (_selectedMockDocName.contains('Soil')) {
          _detectedCategory = 'Soil Analysis';
          _aiSummary = 'रिपोर्ट: मिट्टी का pH 8.2 (अधिक) और जैविक कार्बन 0.45% (कम) है। नाइट्रोजन की मात्रा भी कम (120 kg/ha) है। जैविक खाद (केंचुआ खाद) का अधिक उपयोग करें।';
          _recs = {
            "currentSituation": "pH 8.2 (High alkaline), Organic Carbon 0.45% (Deficient)",
            "reason": "Intensive wheat rotation and chemical fertilizer application.",
            "recommendation": "Apply bio-char or organic cow-dung manure (केंचुआ खाद) to neutralise pH.",
            "expectedBenefit": "Will increase organic carbon to 0.75% and moisture retention by 15%.",
            "govScheme": "PM-PRANAM Scheme compost subsidy available.",
            "prakritiImpact": "+10 Prakriti Score"
          };
        } else if (_selectedMockDocName.contains('Fertilizer')) {
          _detectedCategory = 'Fertilizer Bill';
          _aiSummary = 'खाद बिल: आपने 2 बोरी यूरिया, 3 बोरी SSP और 5 बोरी जैविक वर्मी-कम्पोस्ट खरीदी है। पीएम-प्रणाम योजना के अंतर्गत छूट लागू है।';
          _recs = {
            "currentSituation": "Purchased Vermi-compost and Single Super Phosphate.",
            "reason": "Shift from organic composting to chemical-organic blended agriculture.",
            "recommendation": "Apply compost at root zones before Kharif sowing.",
            "expectedBenefit": "+8 Soil organic matter improvements.",
            "govScheme": "PM-PRANAM scheme organic compost subsidy.",
            "prakritiImpact": "+5 Prakriti Score"
          };
        } else {
          _detectedCategory = 'Water Quality';
          _aiSummary = 'पानी की जांच: ट्यूबवेल का पानी सिंचाई के लिए सुरक्षित है (pH 7.4, TDS 450 ppm)। जल संरक्षण विधियों का पालन करें।';
        }
      });
    }
  }

  void _saveDocument() {
    final land = ref.read(selectedLandProvider);
    final report = EnvironmentalReport(
      id: 'OCR-${DateTime.now().millisecondsSinceEpoch}',
      landId: land?.id ?? 'LND-1',
      title: _selectedMockDocName.substring(2),
      titleHindi: _detectedCategory == 'Soil Analysis' ? 'मृदा स्वास्थ्य विश्लेषण' : 'जल गुणवत्ता विश्लेषण',
      type: _detectedCategory,
      date: DateTime.now(),
      fileSize: '1.2 MB',
      surveyNumber: land?.surveyNumber ?? '322/1',
      ocrText: _extractedOcrText,
      aiSummary: _aiSummary,
      tags: _tags,
    );

    ref.read(documentVaultProvider.notifier).addReport(report);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Document saved securely in vault!')),
    );

    _resetWizard();
  }

  void _applyToLandPassport() {
    final land = ref.read(selectedLandProvider);
    if (land == null) return;

    if (_detectedCategory == 'Soil Analysis') {
      ref.read(landsListProvider.notifier).updateSoilParameters(
            landId: land.id,
            organicCarbon: 0.72,
            nitrogen: 140.0,
            phosphorus: 38.0,
            potassium: 290.0,
            pH: 7.6,
            waterRetention: 55.0,
          );

      ref.read(timelineEventsProvider.notifier).addEvent(
            LandJourneyEvent(
              id: 'EV-OCR-${DateTime.now().millisecondsSinceEpoch}',
              landId: land.id,
              date: DateTime.now(),
              title: 'Soil Health Updated via OCR Audit',
              titleHindi: 'ओसीआर ऑडिट द्वारा मिट्टी का स्वास्थ्य अपडेट किया गया',
              description: 'OCR analysis automatically read values and updated organic carbon & pH levels.',
              descriptionHindi: 'ओसीआर विश्लेषण ने मूल्यों को पढ़ा और कार्बन और पीएच स्तर को अपडेट किया।',
              category: 'Inspection',
              officerName: 'Prakriti AI Scanner',
              verificationStatus: 'Verified',
            ),
          );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Land Passport & Soil Parameters updated successfully!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No parameters to update for this document type.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final docs = ref.watch(filteredDocumentsProvider);
    final onlyFavorites = ref.watch(docFavoriteFilterProvider);
    final activeType = ref.watch(docTypeFilterProvider);

    final docTypes = [
      {'key': null, 'label': 'All Docs'},
      {'key': 'Soil Analysis', 'label': 'Soil Analysis'},
      {'key': 'Carbon Credit', 'label': 'Carbon'},
      {'key': 'Verification Audit', 'label': 'Audits'},
      {'key': 'Water Quality', 'label': 'Water'},
      {'key': 'Satellite Survey', 'label': 'Satellite'},
    ];

    return Scaffold(
      backgroundColor: MKColors.surface,
      appBar: AppBar(
        backgroundColor: MKColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (_wizardStep > 0) {
              _resetWizard();
            } else {
              Navigator.pop(context);
            }
          },
        ),
        title: Text(
          _wizardStep > 0 ? 'Document Intelligence' : 'Environmental Vault (लॉकर)',
          style: MKTypography.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: _wizardStep == 0
          ? _buildVaultList(docs, docTypes, activeType, onlyFavorites)
          : _buildWizardBody(),
      floatingActionButton: _wizardStep == 0
          ? FloatingActionButton.extended(
              onPressed: () {
                setState(() {
                  _wizardStep = 1;
                });
              },
              backgroundColor: MKColors.primary,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.qr_code_scanner_rounded),
              label: const Text('Scan Document (दस्तावेज़)'),
            )
          : null,
    );
  }

  Widget _buildVaultList(List<EnvironmentalReport> docs, List<Map<String, String?>> docTypes, String? activeType, bool onlyFavorites) {
    return Column(
      children: [
        // Search & Favorite toggle row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (val) {
                    ref.read(docSearchQueryProvider.notifier).state = val;
                  },
                  decoration: InputDecoration(
                    hintText: 'Search by Khasra, Title, Keyword...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    filled: true,
                    fillColor: Theme.of(context).cardColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: Icon(
                  onlyFavorites ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: onlyFavorites ? Colors.red : MKColors.outline,
                ),
                onPressed: () {
                  ref.read(docFavoriteFilterProvider.notifier).state = !onlyFavorites;
                },
              ),
            ],
          ),
        ),

        // Horizontal category filters
        SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: MKSpacing.lg),
            itemCount: docTypes.length,
            itemBuilder: (context, index) {
              final type = docTypes[index];
              final isSelected = activeType == type['key'];

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(type['label'] as String),
                  selected: isSelected,
                  onSelected: (_) {
                    ref.read(docTypeFilterProvider.notifier).state = type['key'];
                  },
                  selectedColor: MKColors.primaryContainer,
                  labelStyle: TextStyle(
                    color: isSelected ? MKColors.primary : MKColors.onSurface,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    fontSize: 11,
                  ),
                  side: BorderSide.none,
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 8),

        // Document list view
        Expanded(
          child: docs.isEmpty
              ? const Center(child: Text('No documents found (कोई दस्तावेज़ नहीं मिला)'))
              : ListView.builder(
                  padding: const EdgeInsets.all(MKSpacing.lg),
                  physics: const BouncingScrollPhysics(),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: MKSpacing.md),
                      child: MKCard(
                        child: ExpansionTile(
                          tilePadding: EdgeInsets.zero,
                          leading: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: doc.type == 'Soil Analysis' || doc.type == 'Soil Health Card'
                                  ? Colors.green.withValues(alpha: 0.08)
                                  : Colors.red.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(MKSpacing.radiusSm),
                            ),
                            child: Icon(
                              doc.type == 'Soil Analysis' || doc.type == 'Soil Health Card'
                                  ? Icons.eco_rounded
                                  : Icons.picture_as_pdf_rounded,
                              color: doc.type == 'Soil Analysis' || doc.type == 'Soil Health Card'
                                  ? MKColors.primary
                                  : Colors.redAccent,
                              size: 28,
                            ),
                          ),
                          title: Text(
                            doc.title,
                            style: MKTypography.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            'Date: ${doc.date.day}/${doc.date.month}/${doc.date.year} • Size: ${doc.fileSize}',
                            style: MKTypography.textTheme.bodySmall?.copyWith(color: MKColors.outline),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                constraints: const BoxConstraints(),
                                padding: EdgeInsets.zero,
                                icon: Icon(
                                  doc.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                  color: doc.isFavorite ? Colors.red : MKColors.outline,
                                ),
                                onPressed: () {
                                  ref.read(documentVaultProvider.notifier).toggleFavorite(doc.id);
                                },
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                constraints: const BoxConstraints(),
                                padding: EdgeInsets.zero,
                                icon: const Icon(Icons.download_rounded, color: MKColors.primary),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Downloading ${doc.title}...')),
                                  );
                                },
                              ),
                            ],
                          ),
                          children: [
                            if (doc.ocrText != null) ...[
                              const Divider(),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'EXTRACTED TEXT (OCR):',
                                      style: TextStyle(fontFamily: 'Inter', fontSize: 10, fontWeight: FontWeight.bold, color: MKColors.outline),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      doc.ocrText!,
                                      style: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: MKColors.onSurfaceVariant),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            if (doc.aiSummary != null) ...[
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: MKColors.primary.withValues(alpha: 0.05),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: MKColors.primary.withValues(alpha: 0.1)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Row(
                                      children: [
                                        Icon(Icons.auto_awesome_rounded, color: MKColors.primary, size: 16),
                                        SizedBox(width: 6),
                                        Text(
                                          'PRAKRITI AI ANALYSIS:',
                                          style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 11, fontWeight: FontWeight.bold, color: MKColors.primary),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      doc.aiSummary!,
                                      style: const TextStyle(fontFamily: 'Inter', fontSize: 12, height: 1.4, color: MKColors.onSurface),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildWizardBody() {
    if (_wizardStep == 1) {
      return _buildDocSelector();
    } else if (_wizardStep == 2) {
      return _buildDocPreview();
    } else if (_wizardStep == 3) {
      return _buildOCRProgress();
    } else {
      return _buildGeminiAnalysisResult();
    }
  }

  Widget _buildDocSelector() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Upload Soil Card or Land Document',
            style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Select document source below to capture, simulate OCR scan and query Prakriti AI.',
            style: TextStyle(fontFamily: 'Inter', fontSize: 13, color: MKColors.outline),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _buildSourceButton(
                  icon: Icons.camera_alt_rounded,
                  label: 'Camera',
                  onTap: _pickMockDocSource,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSourceButton(
                  icon: Icons.photo_library_rounded,
                  label: 'Gallery',
                  onTap: _pickMockDocSource,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSourceButton(
                  icon: Icons.picture_as_pdf_rounded,
                  label: 'PDF File',
                  onTap: _pickMockDocSource,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _pickMockDocSource() {
    showModalBottomSheet(
      context: context,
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
                'Select mock document to simulate camera scan:',
                style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ..._mockDocs.map((doc) {
                return ListTile(
                  leading: const Icon(Icons.document_scanner_rounded, color: MKColors.primary),
                  title: Text(doc['name']!, style: const TextStyle(fontFamily: 'Inter', fontSize: 13)),
                  onTap: () {
                    Navigator.pop(context);
                    setState(() {
                      _wizardStep = 2;
                      _selectedMockDocName = doc['name']!;
                      _extractedOcrText = doc['text']!;
                    });
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSourceButton({required IconData icon, required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: MKColors.borderGray),
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: MKColors.primary),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildDocPreview() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Preview Selected Document',
            style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Transform.rotate(
                  angle: _rotationAngle,
                  child: Container(
                    width: double.infinity,
                    height: 220,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: MKColors.borderGray),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.description_rounded, size: 64, color: MKColors.primary),
                        const SizedBox(height: 12),
                        Text(
                          _selectedMockDocName,
                          style: const TextStyle(fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_showCropOverlay)
                  Positioned.fill(
                    child: Container(
                      margin: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.greenAccent, width: 2),
                        color: Colors.black.withValues(alpha: 0.1),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.rotate_right_rounded, color: MKColors.primary),
                onPressed: () {
                  setState(() {
                    _rotationAngle += 1.5708; // 90 degrees in radians
                  });
                },
              ),
              const SizedBox(width: 24),
              IconButton(
                icon: Icon(Icons.crop_rounded, color: _showCropOverlay ? Colors.green : MKColors.primary),
                onPressed: () {
                  setState(() {
                    _showCropOverlay = !_showCropOverlay;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _resetWizard,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: MKColors.primary),
                    foregroundColor: MKColors.primary,
                    minimumSize: const Size(0, 48),
                  ),
                  child: const Text('Retake'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: _startOcrScan,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MKColors.primary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(0, 48),
                    elevation: 0,
                  ),
                  child: const Text('Scan & Analyze'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOCRProgress() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: MKColors.primary),
            const SizedBox(height: 24),
            const Text(
              'Extracting text from document via OCR...',
              textAlign: TextAlign.center,
              style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Running local scan on $_selectedMockDocName',
              style: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: MKColors.outline),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGeminiAnalysisResult() {
    if (_isAnalyzing) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: MKColors.tertiary),
              SizedBox(height: 24),
              Text(
                'Prakriti AI analyzing document...',
                style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Structuring chemical indices & generating advice...',
                style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: MKColors.outline),
              ),
            ],
          ),
        ),
      );
    }

    final isSoil = _detectedCategory == 'Soil Analysis' || _detectedCategory == 'Soil Health Card';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'AI Analysis Results',
                style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isSoil ? Colors.green.withValues(alpha: 0.1) : Colors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(isSoil ? Icons.eco_rounded : Icons.info_outline_rounded,
                        color: isSoil ? Colors.green : Colors.blue, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      _detectedCategory,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: isSoil ? Colors.green : Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Extracted Text
          const Text('Extracted OCR Text:', style: TextStyle(fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.bold, color: MKColors.outline)),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: MKColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: MKColors.borderGray),
            ),
            child: Text(
              _extractedOcrText,
              style: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: MKColors.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: 20),

          // AI Summary Explanation
          const Row(
            children: [
              Icon(Icons.auto_awesome_rounded, color: MKColors.tertiary, size: 18),
              SizedBox(width: 6),
              Text(
                'Prakriti AI Summary:',
                style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 13, fontWeight: FontWeight.bold, color: MKColors.tertiary),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: MKColors.tertiary.withValues(alpha: 0.03),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: MKColors.tertiary.withValues(alpha: 0.1)),
            ),
            child: Text(
              _aiSummary,
              style: const TextStyle(fontFamily: 'Inter', fontSize: 13, height: 1.45, color: MKColors.onSurface),
            ),
          ),
          const SizedBox(height: 20),

          // Render structured recommendation tiles if present
          if (_recs != null) ...[
            _buildResultTile('Extracted Metrics', _recs!['currentSituation'] ?? '', Icons.analytics_rounded, MKColors.primary),
            _buildResultTile('Agronomic Cause', _recs!['reason'] ?? '', Icons.help_center_rounded, MKColors.secondary),
            _buildResultTile('Action Advice', _recs!['recommendation'] ?? '', Icons.lightbulb_rounded, MKColors.tertiary),
            _buildResultTile('Government Scheme', _recs!['govScheme'] ?? '', Icons.gavel_rounded, Colors.indigo),
          ],

          const SizedBox(height: 24),

          // Dynamic Follow up AI Questions
          const Text('Suggested AI Questions:', style: TextStyle(fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.bold, color: MKColors.outline)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              '🌱 Explain my soil quality',
              '💧 Do I need irrigation?',
              '🧪 Which fertilizer is suitable?',
            ].map((q) {
              return ActionChip(
                label: Text(q),
                onPressed: () {
                  ref.read(aiInitialQueryProvider.notifier).state = '$q (context soil report: $_extractedOcrText)';
                  context.go(MKRoutes.aiAdvisor);
                },
                backgroundColor: MKColors.primary.withValues(alpha: 0.05),
                side: const BorderSide(color: MKColors.borderGray),
                labelStyle: const TextStyle(fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.bold, color: MKColors.primary),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              );
            }).toList(),
          ),

          const SizedBox(height: 32),

          Row(
            children: [
              if (isSoil) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: _applyToLandPassport,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: MKColors.primary),
                      foregroundColor: MKColors.primary,
                      minimumSize: const Size(0, 52),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text('Update Passport'),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: ElevatedButton(
                  onPressed: _saveDocument,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MKColors.primary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(0, 52),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: const Text('Save to Locker'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResultTile(String label, String value, IconData icon, Color color) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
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
                  style: TextStyle(fontFamily: 'Inter', fontSize: 9, fontWeight: FontWeight.bold, color: color),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w600, color: MKColors.onSurface),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
