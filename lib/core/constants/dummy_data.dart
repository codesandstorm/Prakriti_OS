import 'dart:math';
import 'package:mitti_khata/core/models/models.dart';

/// Mock AI Advisor QA interaction template
class AiInteraction {
  final String query;
  final String response;
  final String responseHindi;
  final List<String> actionButtons;

  const AiInteraction({
    required this.query,
    required this.response,
    required this.responseHindi,
    required this.actionButtons,
  });
}

/// Repository containing realistic dataset of 50 Lands, 500 timeline events, and 50 reports
class MKDummyData {
  static final List<String> villages = [
    'Ashta', 'Ichhawar', 'Rehti', 'Nasrullaganj', 'Budhni',
    'Shyampur', 'Jawar', 'Bilkisganj', 'Baktara', 'Shahganj'
  ];

  static final List<String> crops = [
    'Soybean (सोयाबीन)', 'Wheat (गेहूं)', 'Gram (चना)',
    'Cotton (कपास)', 'Maize (मक्का)', 'Paddy (धान)'
  ];

  static final List<String> soilTypes = [
    'Deep Black Soil (गहरी काली मिट्टी)',
    'Medium Black Soil (मध्यम काली मिट्टी)',
    'Alluvial Soil (कछारी मिट्टी)',
    'Mixed Red & Black Soil (लाल-काली मिट्टी)'
  ];

  static final List<LandHolding> lands = _generateLands();
  static final List<LandJourneyEvent> timelineEvents = _generateTimelineEvents();
  static final List<EnvironmentalReport> reports = _generateReports();
  static final List<WeatherRecord> weatherCalendar = _generateWeatherCalendar();
  static final List<NotificationItem> notifications = _generateNotifications();
  static final List<TransactionItem> walletTransactions = _generateTransactions();
  static final List<AchievementItem> achievements = _generateAchievements();
  static final List<GovScheme> govSchemes = _generateSchemes();

  static final List<AiInteraction> aiInteractions = [
    const AiInteraction(
      query: 'How is my land?',
      response: 'Your primary land Khasra 322/1 has a Prakriti Score of 82. Soil nitrogen is slightly low. Groundwater and tree cover are optimal.',
      responseHindi: 'आपकी मुख्य भूमि खसरा 322/1 का प्रकृति स्कोर 82 है। मिट्टी में नाइट्रोजन का स्तर थोड़ा कम है। भूजल और पेड़ का घनत्व उत्कृष्ट है।',
      actionButtons: ['Improve Nitrogen', 'Open Soil Passport'],
    ),
    const AiInteraction(
      query: 'What should I plant?',
      response: 'Based on your soil type and current moisture levels, planting Gram (चना) or Mustard (सरसों) is highly recommended for the next rotation cycle.',
      responseHindi: 'आपकी मिट्टी के प्रकार और वर्तमान नमी के आधार पर, अगले चक्र में चना या सरसों लगाने की सलाह दी जाती है।',
      actionButtons: ['View Crop Advisory', 'Check Schemes'],
    ),
    const AiInteraction(
      query: 'How can I improve water?',
      response: 'Initiate field bunding (मेड़बंदी) and drip-irrigation to improve soil water retention and save 30% water usage.',
      responseHindi: 'मिट्टी की जल धारण क्षमता बढ़ाने और 30% पानी की बचत के लिए खेत में मेड़बंदी और ड्रिप सिंचाई प्रणाली शुरू करें।',
      actionButtons: ['Irrigation Guide', 'Subsidy Schemes'],
    ),
  ];

  static List<LandHolding> _generateLands() {
    final rand = Random(42); // Seeded for deterministic generation
    final list = <LandHolding>[];

    for (int i = 1; i <= 50; i++) {
      final village = villages[rand.nextInt(villages.length)];
      final crop = crops[rand.nextInt(crops.length)];
      final soil = soilTypes[rand.nextInt(soilTypes.length)];
      final score = 45 + rand.nextInt(51); // 45 to 95
      
      String status = 'Stable';
      if (score > 75) status = 'Improving';
      if (score < 60) status = 'Degrading';

      final area = 0.5 + rand.nextDouble() * 9.5; // 0.5 to 10.0 hectares
      final surveyNum = '${100 + rand.nextInt(800)}/${1 + rand.nextInt(5)}';

      list.add(LandHolding(
        id: 'LND-$i',
        surveyNumber: surveyNum,
        village: village,
        block: 'Sehore',
        district: 'Sehore',
        areaHectares: double.parse(area.toStringAsFixed(2)),
        primaryCrop: crop,
        prakritiScore: score,
        environmentalStatus: status,
        soilType: soil,
        organicCarbon: double.parse((0.3 + rand.nextDouble() * 1.5).toStringAsFixed(2)),
        nitrogenLevel: double.parse((120 + rand.nextDouble() * 180).toStringAsFixed(1)),
        phosphorusLevel: double.parse((10 + rand.nextDouble() * 40).toStringAsFixed(1)),
        potassiumLevel: double.parse((200 + rand.nextDouble() * 250).toStringAsFixed(1)),
        pHLevel: double.parse((6.2 + rand.nextDouble() * 2.1).toStringAsFixed(1)),
        waterRetentionIndex: double.parse((40 + rand.nextDouble() * 45).toStringAsFixed(1)),
        treeCoverPercentage: double.parse((2 + rand.nextDouble() * 28).toStringAsFixed(1)),
        estimatedCarbonCredits: 10 + rand.nextInt(90),
        isVerified: rand.nextDouble() > 0.15, // 85% verified
        ownerName: i == 1 ? 'Ramkishan Yadav' : 'Farmer $i',
      ));
    }
    return list;
  }

  static List<LandJourneyEvent> _generateTimelineEvents() {
    final rand = Random(42);
    final list = <LandJourneyEvent>[];
    
    final officers = ['Rajesh Kumar (SDM)', 'Sanjay Sharma (Patwari)', 'Amit Verma (Agriculture Officer)', 'Nisha Patel (Soil Expert)'];
    final categories = ['Plantation', 'Inspection', 'Verification', 'Reward', 'Improvement'];

    // Generate ~10 events for each of the 50 lands to reach 500 events
    for (int landIndex = 1; landIndex <= 50; landIndex++) {
      final landId = 'LND-$landIndex';
      for (int eventIndex = 1; eventIndex <= 10; eventIndex++) {
        final daysAgo = 365 - (eventIndex * 35) - rand.nextInt(15);
        final date = DateTime.now().subtract(Duration(days: daysAgo));
        final category = categories[rand.nextInt(categories.length)];
        final officer = officers[rand.nextInt(officers.length)];

        String title = '';
        String titleHindi = '';
        String desc = '';
        String descHindi = '';

        switch (category) {
          case 'Plantation':
            title = 'Tree Plantation Verified';
            titleHindi = 'वृक्षारोपण का सत्यापन';
            desc = 'Planted 25 fruit-bearing saplings along the land boundary.';
            descHindi = 'भूमि सीमा पर 25 फलदार पौधे लगाए गए और सत्यापित किए गए।';
            break;
          case 'Inspection':
            title = 'Soil Sample Collection';
            titleHindi = 'मिट्टी का नमूना संग्रह';
            desc = 'Field representative visited for regular dry-soil sampling.';
            descHindi = 'नियमित मिट्टी परीक्षण के लिए प्रतिनिधि ने खेत का दौरा किया।';
            break;
          case 'Verification':
            title = 'Satellite Green Cover Audit';
            titleHindi = 'सैटेलाइट ग्रीन कवर ऑडिट';
            desc = 'AI verified a 4% increase in winter crop vegetation index.';
            descHindi = 'शीतकालीन फसल वनस्पति सूचकांक में 4% वृद्धि की सैटेलाइट पुष्टि।';
            break;
          case 'Reward':
            title = 'Carbon Credits Awarded';
            titleHindi = 'कार्बन क्रेडिट प्राप्त हुआ';
            desc = 'Disbursed credits for outstanding soil carbon increase.';
            descHindi = 'मिट्टी में कार्बन सुधार के लिए प्रोत्साहन क्रेडिट जारी किया गया।';
            break;
          case 'Improvement':
            title = 'Cover Cropping Initiated';
            titleHindi = 'कवर क्रॉपिंग शुरू की गई';
            desc = 'Switched to organic compost under sustainable practice guidelines.';
            descHindi = 'पर्यावरण दिशानिर्देशों के तहत जैविक खाद का उपयोग शुरू किया गया।';
            break;
        }

        list.add(LandJourneyEvent(
          id: 'EV-$landId-$eventIndex',
          landId: landId,
          date: date,
          title: title,
          titleHindi: titleHindi,
          description: desc,
          descriptionHindi: descHindi,
          category: category,
          officerName: officer,
          verificationStatus: rand.nextDouble() > 0.2 ? 'Verified' : 'Pending',
        ));
      }
    }

    // Sort chronologically
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  static List<EnvironmentalReport> _generateReports() {
    final rand = Random(42);
    final list = <EnvironmentalReport>[];
    final types = ['Soil Analysis', 'Carbon Credit', 'Verification Audit', 'Water Quality', 'Satellite Survey'];

    for (int i = 1; i <= 50; i++) {
      final landId = 'LND-${1 + rand.nextInt(50)}';
      final type = types[rand.nextInt(types.length)];
      final surveyNum = 'Khasra ${100 + rand.nextInt(800)}';
      final date = DateTime.now().subtract(Duration(days: 10 + rand.nextInt(180)));
      
      String title = '';
      String titleHindi = '';

      switch (type) {
        case 'Soil Analysis':
          title = 'Soil Health Certificate';
          titleHindi = 'मृदा स्वास्थ्य प्रमाण पत्र';
          break;
        case 'Carbon Credit':
          title = 'Carbon Yield Report';
          titleHindi = 'कार्बन क्रेडिट रिपोर्ट';
          break;
        case 'Verification Audit':
          title = 'Physical Audit Statement';
          titleHindi = 'भौतिक सत्यापन ऑडिट';
          break;
        case 'Water Quality':
          title = 'Groundwater Analysis';
          titleHindi = 'भूजल गुणवत्ता रिपोर्ट';
          break;
        case 'Satellite Survey':
          title = 'NDVI Remote Sensing Map';
          titleHindi = 'सैटेलाइट रिमोट सेंसिंग मानचित्र';
          break;
      }

      list.add(EnvironmentalReport(
        id: 'REP-$i',
        landId: landId,
        title: '$title ($surveyNum)',
        titleHindi: '$titleHindi ($surveyNum)',
        type: type,
        date: date,
        fileSize: '${(1.2 + rand.nextDouble() * 3.4).toStringAsFixed(1)} MB',
        surveyNumber: surveyNum,
        isFavorite: rand.nextDouble() > 0.7,
      ));
    }

    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  static List<WeatherRecord> _generateWeatherCalendar() {
    final rand = Random(42);
    final list = <WeatherRecord>[];

    for (int i = 0; i < 365; i++) {
      final date = DateTime.now().add(Duration(days: i - 30)); // 30 days past, 335 days future
      final temp = 22.0 + rand.nextInt(18); // 22 to 40 degrees C
      final humidity = 35 + rand.nextInt(45);
      final rainProb = rand.nextInt(100);

      String summary = 'Clear Skies';
      String summaryHindi = 'साफ आसमान';
      String advisory = 'Ideal day for weeding.';
      String advisoryHindi = 'निराई-गुड़ाई के लिए उत्तम दिन है।';

      if (rainProb > 70) {
        summary = 'Heavy Showers';
        summaryHindi = 'भारी वर्षा';
        advisory = 'Delay irrigation. Secure storage.';
        advisoryHindi = 'सिंचाई रोकें। कटी फसल सुरक्षित रखें।';
      } else if (rainProb > 40) {
        summary = 'Overcast';
        summaryHindi = 'बादल छाए हैं';
        advisory = 'Monitor soil humidity before watering.';
        advisoryHindi = 'पानी देने से पहले मिट्टी की नमी की जांच करें।';
      }

      list.add(WeatherRecord(
        date: date,
        temperature: double.parse(temp.toStringAsFixed(1)),
        humidity: humidity,
        rainProbability: rainProb,
        summary: summary,
        summaryHindi: summaryHindi,
        waterRequirementOffset: rainProb > 60 ? -12.0 : 4.5,
        advisory: advisory,
        advisoryHindi: advisoryHindi,
      ));
    }
    return list;
  }

  static List<NotificationItem> _generateNotifications() {
    final rand = Random(42);
    final list = <NotificationItem>[];
    final categories = ['Alert', 'Weather', 'Scheme', 'Audit', 'Score'];

    for (int i = 1; i <= 500; i++) {
      final category = categories[rand.nextInt(categories.length)];
      final daysAgo = rand.nextInt(90);
      final date = DateTime.now().subtract(Duration(days: daysAgo));

      String title = '';
      String titleHindi = '';
      String body = '';
      String bodyHindi = '';

      switch (category) {
        case 'Alert':
          title = 'Soil Degradation Alert';
          titleHindi = 'मृदा स्वास्थ्य चेतावनी';
          body = 'Slight organic carbon decline detected in plot 322/2.';
          bodyHindi = 'खसरा 322/2 में कार्बन स्तर में थोड़ी गिरावट दर्ज की गई है।';
          break;
        case 'Weather':
          title = 'High Rain Warning';
          titleHindi = 'भारी बारिश की चेतावनी';
          body = '85% chance of rain in Sehore blocks tomorrow.';
          bodyHindi = 'कल सीहोर ब्लॉक में 85% बारिश की संभावना है।';
          break;
        case 'Scheme':
          title = 'Prakriti Subsidy Open';
          titleHindi = 'प्राकृतिक खेती सब्सिडी शुरू';
          body = 'Apply for compost pit construction subsidy now.';
          bodyHindi = 'जैविक खाद गड्ढे निर्माण के लिए सरकारी सब्सिडी हेतु आवेदन करें।';
          break;
        case 'Audit':
          title = 'Patwari Verification Scheduled';
          titleHindi = 'पटवारी भौतिक सत्यापन समय';
          body = 'Field audit scheduled on 24th June for tree count verification.';
          bodyHindi = 'वृक्षारोपण सत्यापन के लिए 24 जून को पटवारी द्वारा निरीक्षण।';
          break;
        case 'Score':
          title = 'Prakriti Score Updated';
          titleHindi = 'प्रकृति स्कोर अपडेट किया गया';
          body = 'Your score increased to 82 due to successful tree cover additions.';
          bodyHindi = 'वृक्षारोपण के कारण आपका प्रकृति स्कोर बढ़कर 82 हो गया है।';
          break;
      }

      list.add(NotificationItem(
        id: 'NOT-$i',
        category: category,
        title: title,
        titleHindi: titleHindi,
        body: body,
        bodyHindi: bodyHindi,
        date: date,
        isRead: daysAgo > 3,
        isHighPriority: category == 'Alert' || category == 'Weather',
      ));
    }

    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  static List<TransactionItem> _generateTransactions() {
    final rand = Random(42);
    final list = <TransactionItem>[];
    final categories = ['Soil', 'Tree', 'Water', 'Carbon'];

    for (int i = 1; i <= 1000; i++) {
      final category = categories[rand.nextInt(categories.length)];
      final daysAgo = rand.nextInt(180);
      final date = DateTime.now().subtract(Duration(days: daysAgo));

      String title = '';
      String titleHindi = '';
      int credits = 50 + rand.nextInt(250);
      String impact = '';

      switch (category) {
        case 'Soil':
          title = 'Organic Manure Verification';
          titleHindi = 'जैविक खाद सत्यापन';
          impact = 'Improved organic matter content by 0.12%.';
          break;
        case 'Tree':
          title = 'Boundary Tree Cover';
          titleHindi = 'सीमा पर वृक्षारोपण';
          impact = 'Added 12 saplings absorbing 240kg CO2/yr.';
          break;
        case 'Water':
          title = 'Rainwater Harvesting';
          titleHindi = 'वर्षा जल संचयन';
          impact = 'Saved estimated 3,500 liters of groundwater.';
          break;
        case 'Carbon':
          title = 'No Residue Burning Incentive';
          titleHindi = 'फसल अवशेष न जलाने का प्रोत्साहन';
          impact = 'Prevented 1.2 metric tons of carbon emissions.';
          break;
      }

      list.add(TransactionItem(
        id: 'TX-${100000 + i}',
        title: title,
        titleHindi: titleHindi,
        credits: credits,
        category: category,
        verificationSource: rand.nextBool() ? 'Satellite' : 'Inspection',
        date: date,
        impactText: impact,
      ));
    }

    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  static List<AchievementItem> _generateAchievements() {
    final list = <AchievementItem>[];

    final titles = [
      'Green Guardian', 'Water Protector', 'Carbon Champion', 
      'Healthy Soil Hero', 'Nature Ambassador', 'Tree Plantation Star'
    ];
    final titlesHindi = [
      'पर्यावरण संरक्षक', 'जल रक्षक', 'कार्बन विजेता', 
      'स्वस्थ मिट्टी नायक', 'प्रकृति राजदूत', 'वृक्षारोपण स्टार'
    ];
    final descs = [
      'Successfully verification of boundary green cover.',
      'Adopted rainwater harvesting on survey plot.',
      'Zero residue crop burning recorded this season.',
      'Raised soil organic carbon score above 1.2%.',
      'Helped 3 neighboring farmers adopt organic farming.',
      'Planted and verified 50 border fruit saplings.'
    ];
    final descsHindi = [
      'खेत की मेड़ पर हरित आवरण का सत्यापन पूरा हुआ।',
      'सर्वेक्षण प्लाट पर वर्षा जल संचयन प्रणाली अपनाई गई।',
      'इस सीजन में फसल अवशेष शून्य जलाने का रिकॉर्ड।',
      'मिट्टी का जैविक कार्बन स्तर 1.2% से ऊपर बढ़ाया।',
      '3 अन्य किसानों को जैविक खेती अपनाने में मदद की।',
      'खेत की सीमा पर 50 फलदार पौधे लगाए।'
    ];

    for (int i = 0; i < titles.length; i++) {
      list.add(AchievementItem(
        id: 'ACH-${i + 1}',
        title: titles[i],
        titleHindi: titlesHindi[i],
        description: descs[i],
        descriptionHindi: descsHindi[i],
        iconName: 'eco',
        isUnlocked: i < 3, // first 3 are unlocked
        creditsReward: 100 * (i + 1),
      ));
    }

    // Fill remaining to 100 items
    for (int i = 7; i <= 100; i++) {
      list.add(AchievementItem(
        id: 'ACH-$i',
        title: 'Achievement $i',
        titleHindi: 'उपलब्धि $i',
        description: 'Mock achievement details for $i',
        descriptionHindi: 'सत्यापन विवरण $i',
        iconName: 'star',
        isUnlocked: false,
        creditsReward: 50,
      ));
    }

    return list;
  }

  static List<GovScheme> _generateSchemes() {
    final list = <GovScheme>[];

    final titles = [
      'Prakriti Pension Yojna', 'Organic Manure Subsidy', 
      'Bunding & Water Harvesting Grant', 'Agro-forestry Tree Plant Program'
    ];
    final titlesHindi = [
      'प्रकृति पेंशन योजना', 'जैविक खाद सब्सिडी प्रोत्साहन', 
      'मेड़बंदी एवं जल संचयन अनुदान', 'कृषि-वानिकी वृक्षारोपण कार्यक्रम'
    ];
    final incentives = [
      '₹1,000 / Month starting age 60', '₹5,000 / Hectare for organic transition',
      '80% cost coverage for pond construction', 'Free saplings + ₹50 per tree survival yearly'
    ];
    final eligibility = [
      'Farmer age 18-55, minimum Prakriti score of 75.',
      'Valid Environmental Passport, soil test record.',
      'Minimum land holding 0.5 Hectares in MP.',
      'Verified border coordinates, satellite registration.'
    ];
    final categories = ['Pension', 'Subsidy', 'Water', 'Forestry'];
    final deadlines = ['31 Dec 2026', '15 Aug 2026', '30 Sep 2026', '31 Oct 2026'];
    final documentsList = [
      ['Aadhaar Card', 'Land Passport', 'Bank Passbook'],
      ['Aadhaar Card', 'Soil Test Report', 'Land Registry Document'],
      ['Land Passport', 'Khasra Map (खसरा नक्शा)', 'Aadhaar Card'],
      ['Aadhaar Card', 'Land coordinates proof', 'Self-declaration']
    ];
    final detailsList = [
      ['Age: 18 - 55 years', 'Prakriti Score >= 75', 'MP resident'],
      ['Transitioning to organic farming', 'Minimum 0.5 Hectares land', 'Verified soil status'],
      ['Land under water scarcity block', 'No previous water grants in 3 years', 'Pond layout approval'],
      ['Minimum 0.2 Hectares dedicated to trees', 'Geotagged border registration', 'Self-watering setup']
    ];

    for (int i = 0; i < titles.length; i++) {
      list.add(GovScheme(
        id: 'SCH-${i + 1}',
        title: titles[i],
        titleHindi: titlesHindi[i],
        department: 'Dept of Agriculture, MP (मध्य प्रदेश कृषि विभाग)',
        incentiveText: incentives[i],
        overview: 'Government incentive to encourage sustainable soil practices.',
        eligibility: eligibility[i],
        isApplied: i == 0,
        category: categories[i],
        deadline: deadlines[i],
        requiredDocuments: documentsList[i],
        eligibilityDetails: detailsList[i],
      ));
    }

    // Fill remaining to 50
    for (int i = 5; i <= 50; i++) {
      final category = categories[i % categories.length];
      list.add(GovScheme(
        id: 'SCH-$i',
        title: 'Scheme Yojna $i',
        titleHindi: 'सरकारी योजना $i',
        department: 'Department of Agriculture, MP',
        incentiveText: '₹2,500 subsidy support',
        overview: 'Mock scheme details for farmers.',
        eligibility: 'Open to MP Land holding passport holders.',
        isApplied: false,
        category: category,
        deadline: '31 Dec 2026',
        requiredDocuments: ['Aadhaar Card', 'Land Passport'],
        eligibilityDetails: ['Valid Land Passport', 'MP Resident'],
      ));
    }

    return list;
  }
}
