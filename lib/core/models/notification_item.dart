class NotificationItem {
  final String id;
  final String category;
  final String title;
  final String titleHindi;
  final String body;
  final String bodyHindi;
  final DateTime date;
  final bool isRead;
  final bool isHighPriority;
  final bool isSaved;
  final String? actionLabel;
  final String? actionRoute;

  const NotificationItem({
    required this.id,
    required this.category,
    required this.title,
    required this.titleHindi,
    required this.body,
    required this.bodyHindi,
    required this.date,
    required this.isRead,
    required this.isHighPriority,
    this.isSaved = false,
    this.actionLabel,
    this.actionRoute,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'title': title,
      'titleHindi': titleHindi,
      'body': body,
      'bodyHindi': bodyHindi,
      'date': date.toIso8601String(),
      'isRead': isRead,
      'isHighPriority': isHighPriority,
      'isSaved': isSaved,
      'actionLabel': actionLabel,
      'actionRoute': actionRoute,
    };
  }

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: json['id'] as String,
      category: json['category'] as String,
      title: json['title'] as String,
      titleHindi: json['titleHindi'] as String,
      body: json['body'] as String,
      bodyHindi: json['bodyHindi'] as String,
      date: DateTime.parse(json['date'] as String),
      isRead: json['isRead'] as bool,
      isHighPriority: json['isHighPriority'] as bool,
      isSaved: json['isSaved'] as bool? ?? false,
      actionLabel: json['actionLabel'] as String?,
      actionRoute: json['actionRoute'] as String?,
    );
  }

  NotificationItem copyWith({
    bool? isRead,
    bool? isSaved,
  }) {
    return NotificationItem(
      id: id,
      category: category,
      title: title,
      titleHindi: titleHindi,
      body: body,
      bodyHindi: bodyHindi,
      date: date,
      isRead: isRead ?? this.isRead,
      isHighPriority: isHighPriority,
      isSaved: isSaved ?? this.isSaved,
      actionLabel: actionLabel,
      actionRoute: actionRoute,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationItem &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          isRead == other.isRead &&
          isSaved == other.isSaved;

  @override
  int get hashCode => id.hashCode ^ isRead.hashCode ^ isSaved.hashCode;
}
