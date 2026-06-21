class WeatherRecord {
  final DateTime date;
  final double temperature;
  final int humidity;
  final int rainProbability;
  final String summary;
  final String summaryHindi;
  final double waterRequirementOffset;
  final String advisory;
  final String advisoryHindi;

  const WeatherRecord({
    required this.date,
    required this.temperature,
    required this.humidity,
    required this.rainProbability,
    required this.summary,
    required this.summaryHindi,
    required this.waterRequirementOffset,
    required this.advisory,
    required this.advisoryHindi,
  });

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'temperature': temperature,
      'humidity': humidity,
      'rainProbability': rainProbability,
      'summary': summary,
      'summaryHindi': summaryHindi,
      'waterRequirementOffset': waterRequirementOffset,
      'advisory': advisory,
      'advisoryHindi': advisoryHindi,
    };
  }

  factory WeatherRecord.fromJson(Map<String, dynamic> json) {
    return WeatherRecord(
      date: DateTime.parse(json['date'] as String),
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toInt(),
      rainProbability: (json['rainProbability'] as num).toInt(),
      summary: json['summary'] as String,
      summaryHindi: json['summaryHindi'] as String,
      waterRequirementOffset: (json['waterRequirementOffset'] as num).toDouble(),
      advisory: json['advisory'] as String,
      advisoryHindi: json['advisoryHindi'] as String,
    );
  }
}
