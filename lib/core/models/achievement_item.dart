class AchievementItem {
  final String id;
  final String title;
  final String titleHindi;
  final String description;
  final String descriptionHindi;
  final String iconName;
  final bool isUnlocked;
  final int creditsReward;

  const AchievementItem({
    required this.id,
    required this.title,
    required this.titleHindi,
    required this.description,
    required this.descriptionHindi,
    required this.iconName,
    required this.isUnlocked,
    required this.creditsReward,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'titleHindi': titleHindi,
      'description': description,
      'descriptionHindi': descriptionHindi,
      'iconName': iconName,
      'isUnlocked': isUnlocked,
      'creditsReward': creditsReward,
    };
  }

  factory AchievementItem.fromJson(Map<String, dynamic> json) {
    return AchievementItem(
      id: json['id'] as String,
      title: json['title'] as String,
      titleHindi: json['titleHindi'] as String,
      description: json['description'] as String,
      descriptionHindi: json['descriptionHindi'] as String,
      iconName: json['iconName'] as String,
      isUnlocked: json['isUnlocked'] as bool? ?? false,
      creditsReward: (json['creditsReward'] as num).toInt(),
    );
  }

  AchievementItem copyWith({
    String? id,
    String? title,
    String? titleHindi,
    String? description,
    String? descriptionHindi,
    String? iconName,
    bool? isUnlocked,
    int? creditsReward,
  }) {
    return AchievementItem(
      id: id ?? this.id,
      title: title ?? this.title,
      titleHindi: titleHindi ?? this.titleHindi,
      description: description ?? this.description,
      descriptionHindi: descriptionHindi ?? this.descriptionHindi,
      iconName: iconName ?? this.iconName,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      creditsReward: creditsReward ?? this.creditsReward,
    );
  }
}
