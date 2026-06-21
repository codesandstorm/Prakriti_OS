class LandHolding {
  final String id;
  final String surveyNumber;
  final String village;
  final String block;
  final String district;
  final double areaHectares;
  final String primaryCrop;
  final int prakritiScore;
  final String environmentalStatus;
  final String soilType;
  final double organicCarbon;
  final double nitrogenLevel;
  final double phosphorusLevel;
  final double potassiumLevel;
  final double pHLevel;
  final double waterRetentionIndex;
  final double treeCoverPercentage;
  final int estimatedCarbonCredits;
  final bool isVerified;
  final String ownerName;

  const LandHolding({
    required this.id,
    required this.surveyNumber,
    required this.village,
    required this.block,
    required this.district,
    required this.areaHectares,
    required this.primaryCrop,
    required this.prakritiScore,
    required this.environmentalStatus,
    required this.soilType,
    required this.organicCarbon,
    required this.nitrogenLevel,
    required this.phosphorusLevel,
    required this.potassiumLevel,
    required this.pHLevel,
    required this.waterRetentionIndex,
    required this.treeCoverPercentage,
    required this.estimatedCarbonCredits,
    required this.isVerified,
    required this.ownerName,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'surveyNumber': surveyNumber,
      'village': village,
      'block': block,
      'district': district,
      'areaHectares': areaHectares,
      'primaryCrop': primaryCrop,
      'prakritiScore': prakritiScore,
      'environmentalStatus': environmentalStatus,
      'soilType': soilType,
      'organicCarbon': organicCarbon,
      'nitrogenLevel': nitrogenLevel,
      'phosphorusLevel': phosphorusLevel,
      'potassiumLevel': potassiumLevel,
      'pHLevel': pHLevel,
      'waterRetentionIndex': waterRetentionIndex,
      'treeCoverPercentage': treeCoverPercentage,
      'estimatedCarbonCredits': estimatedCarbonCredits,
      'isVerified': isVerified,
      'ownerName': ownerName,
    };
  }

  factory LandHolding.fromJson(Map<String, dynamic> json) {
    return LandHolding(
      id: json['id'] as String,
      surveyNumber: json['surveyNumber'] as String,
      village: json['village'] as String,
      block: json['block'] as String,
      district: json['district'] as String,
      areaHectares: (json['areaHectares'] as num).toDouble(),
      primaryCrop: json['primaryCrop'] as String,
      prakritiScore: (json['prakritiScore'] as num).toInt(),
      environmentalStatus: json['environmentalStatus'] as String,
      soilType: json['soilType'] as String,
      organicCarbon: (json['organicCarbon'] as num).toDouble(),
      nitrogenLevel: (json['nitrogenLevel'] as num).toDouble(),
      phosphorusLevel: (json['phosphorusLevel'] as num).toDouble(),
      potassiumLevel: (json['potassiumLevel'] as num).toDouble(),
      pHLevel: (json['pHLevel'] as num).toDouble(),
      waterRetentionIndex: (json['waterRetentionIndex'] as num).toDouble(),
      treeCoverPercentage: (json['treeCoverPercentage'] as num).toDouble(),
      estimatedCarbonCredits: (json['estimatedCarbonCredits'] as num).toInt(),
      isVerified: json['isVerified'] as bool? ?? false,
      ownerName: json['ownerName'] as String? ?? 'Ramkishan Patel',
    );
  }

  LandHolding copyWith({
    String? id,
    String? surveyNumber,
    String? village,
    String? block,
    String? district,
    double? areaHectares,
    String? primaryCrop,
    int? prakritiScore,
    String? environmentalStatus,
    String? soilType,
    double? organicCarbon,
    double? nitrogenLevel,
    double? phosphorusLevel,
    double? potassiumLevel,
    double? pHLevel,
    double? waterRetentionIndex,
    double? treeCoverPercentage,
    int? estimatedCarbonCredits,
    bool? isVerified,
    String? ownerName,
  }) {
    return LandHolding(
      id: id ?? this.id,
      surveyNumber: surveyNumber ?? this.surveyNumber,
      village: village ?? this.village,
      block: block ?? this.block,
      district: district ?? this.district,
      areaHectares: areaHectares ?? this.areaHectares,
      primaryCrop: primaryCrop ?? this.primaryCrop,
      prakritiScore: prakritiScore ?? this.prakritiScore,
      environmentalStatus: environmentalStatus ?? this.environmentalStatus,
      soilType: soilType ?? this.soilType,
      organicCarbon: organicCarbon ?? this.organicCarbon,
      nitrogenLevel: nitrogenLevel ?? this.nitrogenLevel,
      phosphorusLevel: phosphorusLevel ?? this.phosphorusLevel,
      potassiumLevel: potassiumLevel ?? this.potassiumLevel,
      pHLevel: pHLevel ?? this.pHLevel,
      waterRetentionIndex: waterRetentionIndex ?? this.waterRetentionIndex,
      treeCoverPercentage: treeCoverPercentage ?? this.treeCoverPercentage,
      estimatedCarbonCredits: estimatedCarbonCredits ?? this.estimatedCarbonCredits,
      isVerified: isVerified ?? this.isVerified,
      ownerName: ownerName ?? this.ownerName,
    );
  }

  bool validate() {
    return id.isNotEmpty && surveyNumber.isNotEmpty && prakritiScore >= 0 && prakritiScore <= 100;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LandHolding &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          surveyNumber == other.surveyNumber &&
          prakritiScore == other.prakritiScore;

  @override
  int get hashCode => id.hashCode ^ surveyNumber.hashCode ^ prakritiScore.hashCode;
}
