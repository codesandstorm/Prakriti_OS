enum SyncActionType {
  applyScheme,
  submitCarbonActivity,
  verifyTimelineEvent,
  updateProfile,
}

class OfflineSyncItem {
  final String id;
  final SyncActionType actionType;
  final Map<String, dynamic> payload;
  final DateTime timestamp;
  final bool isSynced;

  const OfflineSyncItem({
    required this.id,
    required this.actionType,
    required this.payload,
    required this.timestamp,
    this.isSynced = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'actionType': actionType.name,
      'payload': payload,
      'timestamp': timestamp.toIso8601String(),
      'isSynced': isSynced,
    };
  }

  factory OfflineSyncItem.fromJson(Map<String, dynamic> json) {
    return OfflineSyncItem(
      id: json['id'] as String,
      actionType: SyncActionType.values.byName(json['actionType'] as String),
      payload: json['payload'] as Map<String, dynamic>,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isSynced: json['isSynced'] as bool? ?? false,
    );
  }

  OfflineSyncItem copyWith({
    bool? isSynced,
  }) {
    return OfflineSyncItem(
      id: id,
      actionType: actionType,
      payload: payload,
      timestamp: timestamp,
      isSynced: isSynced ?? this.isSynced,
    );
  }
}
