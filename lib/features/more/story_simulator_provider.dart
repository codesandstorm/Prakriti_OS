import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';
import 'package:mitti_khata/features/timeline/timeline_provider.dart';
import 'package:mitti_khata/features/more/wallet_provider.dart';
import 'package:mitti_khata/features/more/document_provider.dart';
import 'package:mitti_khata/features/more/schemes_provider.dart';
import 'package:mitti_khata/features/more/achievements_provider.dart';
import 'package:mitti_khata/features/more/pension_provider.dart';

class SimulationStep {
  final int stepNumber;
  final String title;
  final String titleHindi;
  final String description;
  final String descriptionHindi;
  final String statusText;
  final String actionName;

  const SimulationStep({
    required this.stepNumber,
    required this.title,
    required this.titleHindi,
    required this.description,
    required this.descriptionHindi,
    required this.statusText,
    required this.actionName,
  });
}

class StorySimulatorNotifier extends StateNotifier<int> {
  final Ref _ref;

  StorySimulatorNotifier(this._ref) : super(0);

  static const List<SimulationStep> steps = [
    SimulationStep(
      stepNumber: 1,
      title: 'Farmer Plants Trees',
      titleHindi: 'किसान पेड़ लगाता है',
      description: 'Ramkishan Patel plants 25 border trees (mango and mahogany saplings) along Khasra 322/1\'s boundary and logs it in Mitti Khata.',
      descriptionHindi: 'रामकिशन पटेल अपने खसरा 322/1 की सीमा पर 25 फलदार पौधे लगाते हैं और मिट्टी खाता ऐप में दर्ज करते हैं।',
      statusText: 'Plantation logged • Verification pending',
      actionName: 'Initiate Planting',
    ),
    SimulationStep(
      stepNumber: 2,
      title: 'Officer Verifies',
      titleHindi: 'पटवारी सत्यापन',
      description: 'Sanjay Sharma (Patwari) visits the field, verifies the coordinates, and uploads the verified geo-tagged report.',
      descriptionHindi: 'पटवारी संजय शर्मा खेत का दौरा कर पौधों की संख्या और स्थान का भौतिक सत्यापन करते हैं तथा डिजिटल रिपोर्ट अपलोड करते हैं।',
      statusText: 'Physical Inspection complete',
      actionName: 'Verify Field Survey',
    ),
    SimulationStep(
      stepNumber: 3,
      title: 'Satellite Confirms',
      titleHindi: 'सैटेलाइट से पुष्टि',
      description: 'AI remote sensing satellites process high-resolution NDVI scans, verifying green canopy growth and survival rate.',
      descriptionHindi: 'एआई-संचालित रिमोट सेंसिंग सैटेलाइट चित्रों की मदद से पौधों के जीवित होने और हरियाली की पुष्टि की जाती है।',
      statusText: 'Satellite NDVI Audit Complete',
      actionName: 'Run Satellite Audit',
    ),
    SimulationStep(
      stepNumber: 4,
      title: 'Environmental Passport Updates',
      titleHindi: 'पर्यावरण पासपोर्ट अपडेट',
      description: 'Ramkishan\'s digital Environmental Passport updates instantly, showing tree cover percentage rising from 12.5% to 18.0%.',
      descriptionHindi: 'रामकिशन का सॉइल और एन्वायरनमेंटल पासपोर्ट तुरंत अपडेट होता है, जिसमें वृक्ष आवरण 12.5% से बढ़कर 18.0% हो जाता है।',
      statusText: 'Canopy coverage updated to 18.0%',
      actionName: 'Update Passport',
    ),
    SimulationStep(
      stepNumber: 5,
      title: 'Prakriti Score Increases',
      titleHindi: 'प्रकृति स्कोर में बढ़ोतरी',
      description: 'Based on verified tree survival and ecological improvements, Ramkishan\'s Prakriti Score shoots up from 73 to 85.',
      descriptionHindi: 'पेड़ों के विकास और पर्यावरण सुधार के आधार पर रामकिशन का प्रकृति स्कोर 73 से बढ़कर 85 हो जाता है।',
      statusText: 'Prakriti Score updated to 85/100',
      actionName: 'Recalculate Score',
    ),
    SimulationStep(
      stepNumber: 6,
      title: 'Credits Awarded',
      titleHindi: 'क्रेडिट प्रदान किया गया',
      description: 'Environmental Economy unlocks! Ramkishan is awarded 500 Mitti Credits for carbon sequestration contributions.',
      descriptionHindi: 'पर्यावरण अर्थव्यवस्था का लाभ! कार्बन सोखने के योगदान के लिए रामकिशन को 500 मिट्टी क्रेडिट प्रदान किए जाते हैं।',
      statusText: '+500 Mitti Credits disbursed to Wallet',
      actionName: 'Disburse Credits',
    ),
    SimulationStep(
      stepNumber: 7,
      title: 'Pension Projection Increases',
      titleHindi: 'पेंशन अनुमान में वृद्धि',
      description: 'The earned Mitti Credits increase Ramkishan\'s projected monthly Prakriti Pension from ₹1,000 to ₹1,350.',
      descriptionHindi: 'कमाए गए मिट्टी क्रेडिट से रामकिशन की अनुमानित मासिक प्रकृति पेंशन ₹1,000 से बढ़कर ₹1,350 हो जाती है।',
      statusText: 'Projected monthly payout: ₹1,350',
      actionName: 'Update Pension Estimate',
    ),
    SimulationStep(
      stepNumber: 8,
      title: 'Government Scheme Unlocked',
      titleHindi: 'सरकारी योजना अनलॉक',
      description: 'With a Prakriti Score above 75, Ramkishan unlocks eligibility for the MP government\'s Agro-forestry Subsidy and organic seeds program.',
      descriptionHindi: 'प्रकृति स्कोर 75 से अधिक होने के कारण रामकिशन कृषि-वानिकी अनुदान और मुफ्त जैविक बीज जैसी योजनाओं के पात्र हो जाते हैं।',
      statusText: 'MP Agro-Forestry Subsidy unlocked',
      actionName: 'Unlock Yojna',
    ),
    SimulationStep(
      stepNumber: 9,
      title: 'Achievement Unlocked',
      titleHindi: 'उपलब्धि अनलॉक',
      description: 'A beautiful "Tree Plantation Star" Achievement badge is unlocked and awarded to Ramkishan\'s digital profile.',
      descriptionHindi: 'रामकिशन के प्रोफाइल में एक सुंदर "वृक्षारोपण स्टार" पर्यावरण मेडल अनलॉक होकर जुड़ जाता है।',
      statusText: '"Tree Plantation Star" badge active',
      actionName: 'Award Badge',
    ),
    SimulationStep(
      stepNumber: 10,
      title: 'Dashboard Updates Automatically',
      titleHindi: 'डैशबोर्ड स्वतः अपडेट',
      description: 'Mitti Khata integrates all verified status changes, showcasing the completed environmental lifecycle on the main dashboard.',
      descriptionHindi: 'मिट्टी खाता ऐप में सभी सत्यापन पूर्ण होने के बाद मुख्य डैशबोर्ड पर नया स्कोर, वॉलेट क्रेडिट और उपलब्धियां दिखने लगती हैं।',
      statusText: 'Demo completed successfully!',
      actionName: 'View Updated Dashboard',
    ),
  ];

  void advanceStep() {
    if (state >= 10) return;
    
    state = state + 1;
    _applyMutationsForStep(state);
  }

  void reset() {
    state = 0;
    _ref.read(landsListProvider.notifier).reset();
    _ref.read(timelineEventsProvider.notifier).reset();
    _ref.read(walletTransactionsProvider.notifier).reset();
    _ref.read(walletBalanceProvider.notifier).reset();
    _ref.read(documentVaultProvider.notifier).reset();
    _ref.read(govSchemesProvider.notifier).reset();
    _ref.read(achievementsProvider.notifier).reset();
    _ref.read(pensionSimProvider.notifier).reset();
  }

  void _applyMutationsForStep(int currentStep) {
    switch (currentStep) {
      case 1:
        // Step 1: Farmer plants trees -> Add timeline event (Pending verification)
        _ref.read(timelineEventsProvider.notifier).addEvent(
          LandJourneyEvent(
            id: 'SIM-EV-PLANT',
            landId: 'LND-1',
            date: DateTime.now(),
            title: 'Border Tree Plantation Initiated',
            titleHindi: 'मेड़ पर वृक्षारोपण शुरू किया गया',
            description: 'Farmer planted 25 border saplings (Mango, Teak) on survey plot.',
            descriptionHindi: 'कृषक ने खसरा भूमि सीमा पर 25 पौधे (आम, सागौन) रोपित किए।',
            category: 'Plantation',
            officerName: 'Self (स्वयं)',
            verificationStatus: 'Pending',
          ),
        );
        break;

      case 2:
        // Step 2: Officer verifies -> Verify timeline event, add physical audit document
        _ref.read(timelineEventsProvider.notifier).verifyEvent('SIM-EV-PLANT', 'Sanjay Sharma (Patwari)');
        _ref.read(documentVaultProvider.notifier).addReport(
          EnvironmentalReport(
            id: 'SIM-REP-AUDIT',
            landId: 'LND-1',
            title: 'Border Tree Verification Statement (Khasra 322/1)',
            titleHindi: 'सीमा वृक्षारोपण भौतिक सत्यापन रिपोर्ट',
            type: 'Verification Audit',
            date: DateTime.now(),
            fileSize: '1.4 MB',
            surveyNumber: 'Khasra 322/1',
          ),
        );
        break;

      case 3:
        // Step 3: Satellite confirms -> Add satellite audit event, add NDVI survey document
        _ref.read(timelineEventsProvider.notifier).addEvent(
          LandJourneyEvent(
            id: 'SIM-EV-SAT',
            landId: 'LND-1',
            date: DateTime.now(),
            title: 'Satellite Remote Sensing Audit',
            titleHindi: 'सैटेलाइट रिमोट सेंसिंग ऑडिट',
            description: 'AI satellite scan confirmed 100% border tree survival and location validation.',
            descriptionHindi: 'सैटेलाइट चित्रों द्वारा 100% पौधों की उत्तरजीविता और मेड़बंदी निर्देशांक की पुष्टि।',
            category: 'Verification',
            officerName: 'National Remote Sensing Centre',
            verificationStatus: 'Verified',
          ),
        );
        _ref.read(documentVaultProvider.notifier).addReport(
          EnvironmentalReport(
            id: 'SIM-REP-NDVI',
            landId: 'LND-1',
            title: 'High Resolution NDVI Canopy Map (Khasra 322/1)',
            titleHindi: 'सैटेलाइट सघनता हरियाली मानचित्र',
            type: 'Satellite Survey',
            date: DateTime.now(),
            fileSize: '2.8 MB',
            surveyNumber: 'Khasra 322/1',
          ),
        );
        break;

      case 4:
        // Step 4: Environmental Passport updates -> update tree cover from 12.5% to 18.0%
        final oldLand = _ref.read(landsListProvider).firstWhere((l) => l.id == 'LND-1');
        _ref.read(landsListProvider.notifier).updateLandScore(
          'LND-1', 
          oldLand.prakritiScore, 
          18.0, 
          oldLand.estimatedCarbonCredits,
        );
        break;

      case 5:
        // Step 5: Prakriti Score increases -> update score from 73 to 85
        final land = _ref.read(landsListProvider).firstWhere((l) => l.id == 'LND-1');
        _ref.read(landsListProvider.notifier).updateLandScore(
          'LND-1', 
          85, 
          land.treeCoverPercentage, 
          land.estimatedCarbonCredits + 50,
        );
        break;

      case 6:
        // Step 6: Credits awarded -> Add transaction, increment balance
        _ref.read(walletTransactionsProvider.notifier).addTransaction(
          TransactionItem(
            id: 'SIM-TX-CREDIT',
            title: 'Boundary Tree Survival Incentive',
            titleHindi: 'सीमा वृक्षारोपण उत्तरजीविता प्रोत्साहन',
            credits: 500,
            category: 'Tree',
            verificationSource: 'Satellite & Physical',
            date: DateTime.now(),
            impactText: 'Sequestrated 500kg CO2 equivalents per annum.',
          ),
        );
        _ref.read(walletBalanceProvider.notifier).addCredits(500);
        break;

      case 7:
        // Step 7: Pension projection increases -> Update pension state (increases trees planted in the pension sim)
        _ref.read(pensionSimProvider.notifier).updateTrees(35); // 10 base + 25 planted
        break;

      case 8:
        // Step 8: Government scheme unlocked -> add MP Agroforestry Yojna
        _ref.read(govSchemesProvider.notifier).addScheme(
          const GovScheme(
            id: 'SIM-SCH-AGRO',
            title: 'MP Agroforestry Subsidy Scheme',
            titleHindi: 'म.प्र. कृषि-वानिकी अनुदान योजना',
            department: 'Madhya Pradesh Forest Department',
            incentiveText: '₹120 survival cash incentive per tree annually',
            overview: 'State DBT program for boundary tree conservation.',
            eligibility: 'Prakriti Score >= 80, verified border tree count.',
            isApplied: false,
            category: 'Forestry',
            deadline: '31 Dec 2026',
            requiredDocuments: ['Aadhaar Card', 'Sapling Receipts'],
            eligibilityDetails: ['Prakriti Score >= 80', 'Verified border coordinates'],
          ),
        );
        break;

      case 9:
        // Step 9: Achievement unlocked -> unlock 'ACH-6' (Tree Plantation Star)
        _ref.read(achievementsProvider.notifier).unlockAchievement('ACH-6');
        break;

      case 10:
        // Step 10: Dashboard updates -> home page reads the new score 85 and credits 745 automatically.
        // Handled naturally via home widgets watching selectedLandProvider and walletBalanceProvider!
        break;
    }
  }
}

final storySimulatorProvider = StateNotifierProvider<StorySimulatorNotifier, int>((ref) {
  return StorySimulatorNotifier(ref);
});
