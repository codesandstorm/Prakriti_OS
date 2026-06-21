class TransactionItem {
  final String id;
  final String title;
  final String titleHindi;
  final int credits;
  final String category;
  final String verificationSource;
  final DateTime date;
  final String impactText;

  const TransactionItem({
    required this.id,
    required this.title,
    required this.titleHindi,
    required this.credits,
    required this.category,
    required this.verificationSource,
    required this.date,
    required this.impactText,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'titleHindi': titleHindi,
      'credits': credits,
      'category': category,
      'verificationSource': verificationSource,
      'date': date.toIso8601String(),
      'impactText': impactText,
    };
  }

  factory TransactionItem.fromJson(Map<String, dynamic> json) {
    return TransactionItem(
      id: json['id'] as String,
      title: json['title'] as String,
      titleHindi: json['titleHindi'] as String,
      credits: (json['credits'] as num).toInt(),
      category: json['category'] as String,
      verificationSource: json['verificationSource'] as String,
      date: DateTime.parse(json['date'] as String),
      impactText: json['impactText'] as String,
    );
  }
}
