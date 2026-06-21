class FarmerProfile {
  final String fullName;
  final String fullNameHindi;
  final String mobileNumber;
  final String aadhaarLastFour;
  final String village;
  final String block;
  final String district;
  final String state;
  final String occupation;
  final String photoInitials;
  final String? localPhotoPath;

  final String praktitiId;
  final int praktitiScore;
  final String verificationStatus;
  final bool digiLockerLinked;
  final bool mParivaarLinked;
  final bool aadhaarLinked;

  final bool isZeroBurningPledge;
  final bool isCarbonChampion;
  final bool isSoilHealthCertified;
  final bool isSchemeEnrolled;

  final String languageCode;
  final String languageName;

  final bool isDarkMode;
  final int fontScaleIndex;

  final bool notificationsEnabled;
  final bool weeklyDigest;
  final bool environmentalAlerts;
  final bool schemeAlerts;
  final bool syncAlerts;

  final String aiLanguage;
  final bool aiVoiceEnabled;
  final String aiContextDepth;
  final bool aiUsePersonalData;

  final bool dataSharedWithGovt;
  final bool autoSync;

  const FarmerProfile({
    this.fullName = 'Ramkishan Patel',
    this.fullNameHindi = 'रामकिशन पटेल',
    this.mobileNumber = '+91 98765 43210',
    this.aadhaarLastFour = '4321',
    this.village = 'Khirkiya',
    this.block = 'Harda Block',
    this.district = 'Harda',
    this.state = 'Madhya Pradesh',
    this.occupation = 'Marginal Farmer',
    this.photoInitials = 'RP',
    this.localPhotoPath,
    this.praktitiId = 'MP.HRD.2024.001',
    this.praktitiScore = 73,
    this.verificationStatus = 'Verified',
    this.digiLockerLinked = false,
    this.mParivaarLinked = true,
    this.aadhaarLinked = true,
    this.isZeroBurningPledge = true,
    this.isCarbonChampion = false,
    this.isSoilHealthCertified = true,
    this.isSchemeEnrolled = true,
    this.languageCode = 'hi',
    this.languageName = 'हिंदी',
    this.isDarkMode = false,
    this.fontScaleIndex = 1,
    this.notificationsEnabled = true,
    this.weeklyDigest = true,
    this.environmentalAlerts = true,
    this.schemeAlerts = true,
    this.syncAlerts = false,
    this.aiLanguage = 'mixed',
    this.aiVoiceEnabled = true,
    this.aiContextDepth = 'standard',
    this.aiUsePersonalData = true,
    this.dataSharedWithGovt = true,
    this.autoSync = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'fullNameHindi': fullNameHindi,
      'mobileNumber': mobileNumber,
      'aadhaarLastFour': aadhaarLastFour,
      'village': village,
      'block': block,
      'district': district,
      'state': state,
      'occupation': occupation,
      'photoInitials': photoInitials,
      'localPhotoPath': localPhotoPath,
      'praktitiId': praktitiId,
      'praktitiScore': praktitiScore,
      'verificationStatus': verificationStatus,
      'digiLockerLinked': digiLockerLinked,
      'mParivaarLinked': mParivaarLinked,
      'aadhaarLinked': aadhaarLinked,
      'isZeroBurningPledge': isZeroBurningPledge,
      'isCarbonChampion': isCarbonChampion,
      'isSoilHealthCertified': isSoilHealthCertified,
      'isSchemeEnrolled': isSchemeEnrolled,
      'languageCode': languageCode,
      'languageName': languageName,
      'isDarkMode': isDarkMode,
      'fontScaleIndex': fontScaleIndex,
      'notificationsEnabled': notificationsEnabled,
      'weeklyDigest': weeklyDigest,
      'environmentalAlerts': environmentalAlerts,
      'schemeAlerts': schemeAlerts,
      'syncAlerts': syncAlerts,
      'aiLanguage': aiLanguage,
      'aiVoiceEnabled': aiVoiceEnabled,
      'aiContextDepth': aiContextDepth,
      'aiUsePersonalData': aiUsePersonalData,
      'dataSharedWithGovt': dataSharedWithGovt,
      'autoSync': autoSync,
    };
  }

  factory FarmerProfile.fromJson(Map<String, dynamic> json) {
    return FarmerProfile(
      fullName: json['fullName'] ?? 'Ramkishan Patel',
      fullNameHindi: json['fullNameHindi'] ?? 'रामकिशन पटेल',
      mobileNumber: json['mobileNumber'] ?? '+91 98765 43210',
      aadhaarLastFour: json['aadhaarLastFour'] ?? '4321',
      village: json['village'] ?? 'Khirkiya',
      block: json['block'] ?? 'Harda Block',
      district: json['district'] ?? 'Harda',
      state: json['state'] ?? 'Madhya Pradesh',
      occupation: json['occupation'] ?? 'Marginal Farmer',
      photoInitials: json['photoInitials'] ?? 'RP',
      localPhotoPath: json['localPhotoPath'],
      praktitiId: json['praktitiId'] ?? 'MP.HRD.2024.001',
      praktitiScore: json['praktitiScore'] ?? 73,
      verificationStatus: json['verificationStatus'] ?? 'Verified',
      digiLockerLinked: json['digiLockerLinked'] ?? false,
      mParivaarLinked: json['mParivaarLinked'] ?? true,
      aadhaarLinked: json['aadhaarLinked'] ?? true,
      isZeroBurningPledge: json['isZeroBurningPledge'] ?? true,
      isCarbonChampion: json['isCarbonChampion'] ?? false,
      isSoilHealthCertified: json['isSoilHealthCertified'] ?? true,
      isSchemeEnrolled: json['isSchemeEnrolled'] ?? true,
      languageCode: json['languageCode'] ?? 'hi',
      languageName: json['languageName'] ?? 'हिंदी',
      isDarkMode: json['isDarkMode'] ?? false,
      fontScaleIndex: json['fontScaleIndex'] ?? 1,
      notificationsEnabled: json['notificationsEnabled'] ?? true,
      weeklyDigest: json['weeklyDigest'] ?? true,
      environmentalAlerts: json['environmentalAlerts'] ?? true,
      schemeAlerts: json['schemeAlerts'] ?? true,
      syncAlerts: json['syncAlerts'] ?? false,
      aiLanguage: json['aiLanguage'] ?? 'mixed',
      aiVoiceEnabled: json['aiVoiceEnabled'] ?? true,
      aiContextDepth: json['aiContextDepth'] ?? 'standard',
      aiUsePersonalData: json['aiUsePersonalData'] ?? true,
      dataSharedWithGovt: json['dataSharedWithGovt'] ?? true,
      autoSync: json['autoSync'] ?? true,
    );
  }

  FarmerProfile copyWith({
    String? fullName,
    String? fullNameHindi,
    String? mobileNumber,
    String? aadhaarLastFour,
    String? village,
    String? block,
    String? district,
    String? state,
    String? occupation,
    String? photoInitials,
    String? localPhotoPath,
    String? praktitiId,
    int? praktitiScore,
    String? verificationStatus,
    bool? digiLockerLinked,
    bool? mParivaarLinked,
    bool? aadhaarLinked,
    bool? isZeroBurningPledge,
    bool? isCarbonChampion,
    bool? isSoilHealthCertified,
    bool? isSchemeEnrolled,
    String? languageCode,
    String? languageName,
    bool? isDarkMode,
    int? fontScaleIndex,
    bool? notificationsEnabled,
    bool? weeklyDigest,
    bool? environmentalAlerts,
    bool? schemeAlerts,
    bool? syncAlerts,
    String? aiLanguage,
    bool? aiVoiceEnabled,
    String? aiContextDepth,
    bool? aiUsePersonalData,
    bool? dataSharedWithGovt,
    bool? autoSync,
  }) {
    return FarmerProfile(
      fullName: fullName ?? this.fullName,
      fullNameHindi: fullNameHindi ?? this.fullNameHindi,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      aadhaarLastFour: aadhaarLastFour ?? this.aadhaarLastFour,
      village: village ?? this.village,
      block: block ?? this.block,
      district: district ?? this.district,
      state: state ?? this.state,
      occupation: occupation ?? this.occupation,
      photoInitials: photoInitials ?? this.photoInitials,
      localPhotoPath: localPhotoPath ?? this.localPhotoPath,
      praktitiId: praktitiId ?? this.praktitiId,
      praktitiScore: praktitiScore ?? this.praktitiScore,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      digiLockerLinked: digiLockerLinked ?? this.digiLockerLinked,
      mParivaarLinked: mParivaarLinked ?? this.mParivaarLinked,
      aadhaarLinked: aadhaarLinked ?? this.aadhaarLinked,
      isZeroBurningPledge: isZeroBurningPledge ?? this.isZeroBurningPledge,
      isCarbonChampion: isCarbonChampion ?? this.isCarbonChampion,
      isSoilHealthCertified: isSoilHealthCertified ?? this.isSoilHealthCertified,
      isSchemeEnrolled: isSchemeEnrolled ?? this.isSchemeEnrolled,
      languageCode: languageCode ?? this.languageCode,
      languageName: languageName ?? this.languageName,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      fontScaleIndex: fontScaleIndex ?? this.fontScaleIndex,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      weeklyDigest: weeklyDigest ?? this.weeklyDigest,
      environmentalAlerts: environmentalAlerts ?? this.environmentalAlerts,
      schemeAlerts: schemeAlerts ?? this.schemeAlerts,
      syncAlerts: syncAlerts ?? this.syncAlerts,
      aiLanguage: aiLanguage ?? this.aiLanguage,
      aiVoiceEnabled: aiVoiceEnabled ?? this.aiVoiceEnabled,
      aiContextDepth: aiContextDepth ?? this.aiContextDepth,
      aiUsePersonalData: aiUsePersonalData ?? this.aiUsePersonalData,
      dataSharedWithGovt: dataSharedWithGovt ?? this.dataSharedWithGovt,
      autoSync: autoSync ?? this.autoSync,
    );
  }

  bool validate() {
    return fullName.isNotEmpty && mobileNumber.length >= 10 && village.isNotEmpty;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FarmerProfile &&
          runtimeType == other.runtimeType &&
          praktitiId == other.praktitiId &&
          fullName == other.fullName &&
          praktitiScore == other.praktitiScore;

  @override
  int get hashCode => praktitiId.hashCode ^ fullName.hashCode ^ praktitiScore.hashCode;
}
