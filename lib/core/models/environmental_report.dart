class EnvironmentalReport {
  final String id;
  final String landId;
  final String title;
  final String titleHindi;
  final String type;
  final DateTime date;
  final String fileSize;
  final String surveyNumber;
  final bool isFavorite;
  final String? ocrText;
  final String? aiSummary;
  final List<String>? tags;
  final String? imagePath;

  const EnvironmentalReport({
    required this.id,
    required this.landId,
    required this.title,
    required this.titleHindi,
    required this.type,
    required this.date,
    required this.fileSize,
    required this.surveyNumber,
    this.isFavorite = false,
    this.ocrText,
    this.aiSummary,
    this.tags,
    this.imagePath,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'landId': landId,
      'title': title,
      'titleHindi': titleHindi,
      'type': type,
      'date': date.toIso8601String(),
      'fileSize': fileSize,
      'surveyNumber': surveyNumber,
      'isFavorite': isFavorite,
      'ocrText': ocrText,
      'aiSummary': aiSummary,
      'tags': tags,
      'imagePath': imagePath,
    };
  }

  factory EnvironmentalReport.fromJson(Map<String, dynamic> json) {
    return EnvironmentalReport(
      id: json['id'] as String,
      landId: json['landId'] as String,
      title: json['title'] as String,
      titleHindi: json['titleHindi'] as String,
      type: json['type'] as String,
      date: DateTime.parse(json['date'] as String),
      fileSize: json['fileSize'] as String,
      surveyNumber: json['surveyNumber'] as String,
      isFavorite: json['isFavorite'] as bool? ?? false,
      ocrText: json['ocrText'] as String?,
      aiSummary: json['aiSummary'] as String?,
      tags: (json['tags'] as List?)?.map((e) => e.toString()).toList(),
      imagePath: json['imagePath'] as String?,
    );
  }

  EnvironmentalReport copyWith({
    bool? isFavorite,
    String? id,
    String? landId,
    String? title,
    String? titleHindi,
    String? type,
    DateTime? date,
    String? fileSize,
    String? surveyNumber,
    String? ocrText,
    String? aiSummary,
    List<String>? tags,
    String? imagePath,
  }) {
    return EnvironmentalReport(
      id: id ?? this.id,
      landId: landId ?? this.landId,
      title: title ?? this.title,
      titleHindi: titleHindi ?? this.titleHindi,
      type: type ?? this.type,
      date: date ?? this.date,
      fileSize: fileSize ?? this.fileSize,
      surveyNumber: surveyNumber ?? this.surveyNumber,
      isFavorite: isFavorite ?? this.isFavorite,
      ocrText: ocrText ?? this.ocrText,
      aiSummary: aiSummary ?? this.aiSummary,
      tags: tags ?? this.tags,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EnvironmentalReport &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          isFavorite == other.isFavorite;

  @override
  int get hashCode => id.hashCode ^ isFavorite.hashCode;
}
