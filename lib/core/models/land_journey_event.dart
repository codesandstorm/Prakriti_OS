class LandJourneyEvent {
  final String id;
  final String landId;
  final DateTime date;
  final String title;
  final String titleHindi;
  final String description;
  final String descriptionHindi;
  final String category;
  final String officerName;
  final String verificationStatus;
  final String? imageUrl;

  const LandJourneyEvent({
    required this.id,
    required this.landId,
    required this.date,
    required this.title,
    required this.titleHindi,
    required this.description,
    required this.descriptionHindi,
    required this.category,
    required this.officerName,
    required this.verificationStatus,
    this.imageUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'landId': landId,
      'date': date.toIso8601String(),
      'title': title,
      'titleHindi': titleHindi,
      'description': description,
      'descriptionHindi': descriptionHindi,
      'category': category,
      'officerName': officerName,
      'verificationStatus': verificationStatus,
      'imageUrl': imageUrl,
    };
  }

  factory LandJourneyEvent.fromJson(Map<String, dynamic> json) {
    return LandJourneyEvent(
      id: json['id'] as String,
      landId: json['landId'] as String,
      date: DateTime.parse(json['date'] as String),
      title: json['title'] as String,
      titleHindi: json['titleHindi'] as String,
      description: json['description'] as String,
      descriptionHindi: json['descriptionHindi'] as String,
      category: json['category'] as String,
      officerName: json['officerName'] as String,
      verificationStatus: json['verificationStatus'] as String,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  LandJourneyEvent copyWith({
    String? id,
    String? landId,
    DateTime? date,
    String? title,
    String? titleHindi,
    String? description,
    String? descriptionHindi,
    String? category,
    String? officerName,
    String? verificationStatus,
    String? imageUrl,
  }) {
    return LandJourneyEvent(
      id: id ?? this.id,
      landId: landId ?? this.landId,
      date: date ?? this.date,
      title: title ?? this.title,
      titleHindi: titleHindi ?? this.titleHindi,
      description: description ?? this.description,
      descriptionHindi: descriptionHindi ?? this.descriptionHindi,
      category: category ?? this.category,
      officerName: officerName ?? this.officerName,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LandJourneyEvent &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          verificationStatus == other.verificationStatus;

  @override
  int get hashCode => id.hashCode ^ verificationStatus.hashCode;
}
