import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';
import '../network/api_client.dart';
import '../../core/constants/dummy_data.dart';

class NotificationRepository {
  final ApiClient apiClient;
  static const _notificationsKey = 'mk_p9_notifications';

  NotificationRepository({required this.apiClient});

  Future<List<NotificationItem>> getNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final localStr = prefs.getString(_notificationsKey);
    if (localStr != null) {
      final List dec = jsonDecode(localStr);
      return dec.map((e) => NotificationItem.fromJson(e as Map<String, dynamic>)).toList();
    }
    final list = MKDummyData.notifications;
    await saveNotifications(list);
    return list;
  }

  Future<void> saveNotifications(List<NotificationItem> list) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_notificationsKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }
}
