class GovScheme {
  final String id;
  final String title;
  final String titleHindi;
  final String department;
  final String incentiveText;
  final String overview;
  final String eligibility;
  final bool isApplied;
  final String category;
  final bool isBookmarked;
  final String deadline;
  final List<String> requiredDocuments;
  final List<String> eligibilityDetails;

  const GovScheme({
    required this.id,
    required this.title,
    required this.titleHindi,
    required this.department,
    required this.incentiveText,
    required this.overview,
    required this.eligibility,
    required this.isApplied,
    required this.category,
    this.isBookmarked = false,
    required this.deadline,
    required this.requiredDocuments,
    required this.eligibilityDetails,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'titleHindi': titleHindi,
      'department': department,
      'incentiveText': incentiveText,
      'overview': overview,
      'eligibility': eligibility,
      'isApplied': isApplied,
      'category': category,
      'isBookmarked': isBookmarked,
      'deadline': deadline,
      'requiredDocuments': requiredDocuments,
      'eligibilityDetails': eligibilityDetails,
    };
  }

  factory GovScheme.fromJson(Map<String, dynamic> json) {
    return GovScheme(
      id: json['id'] as String,
      title: json['title'] as String,
      titleHindi: json['titleHindi'] as String,
      department: json['department'] as String,
      incentiveText: json['incentiveText'] as String,
      overview: json['overview'] as String,
      eligibility: json['eligibility'] as String,
      isApplied: json['isApplied'] as bool,
      category: json['category'] as String,
      isBookmarked: json['isBookmarked'] as bool? ?? false,
      deadline: json['deadline'] as String,
      requiredDocuments: (json['requiredDocuments'] as List).map((e) => e.toString()).toList(),
      eligibilityDetails: (json['eligibilityDetails'] as List).map((e) => e.toString()).toList(),
    );
  }

  GovScheme copyWith({
    bool? isApplied,
    bool? isBookmarked,
  }) {
    return GovScheme(
      id: id,
      title: title,
      titleHindi: titleHindi,
      department: department,
      incentiveText: incentiveText,
      overview: overview,
      eligibility: eligibility,
      isApplied: isApplied ?? this.isApplied,
      category: category,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      deadline: deadline,
      requiredDocuments: requiredDocuments,
      eligibilityDetails: eligibilityDetails,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GovScheme &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          isApplied == other.isApplied &&
          isBookmarked == other.isBookmarked;

  @override
  int get hashCode => id.hashCode ^ isApplied.hashCode ^ isBookmarked.hashCode;
}
