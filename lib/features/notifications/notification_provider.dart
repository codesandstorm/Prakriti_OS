import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/core/network/sync_engine.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';

// ── Search & Filter State Providers ──
final notificationSearchQueryProvider = StateProvider<String>((ref) => '');
final notificationCategoryProvider = StateProvider<String?>((ref) => null); // Alert, Weather, Scheme, Audit, Score

// ── Notifications state notifier ──
class NotificationsNotifier extends StateNotifier<List<NotificationItem>> {
  final Ref _ref;

  NotificationsNotifier(this._ref) : super([]) {
    initialize();
  }

  Future<void> initialize() async {
    final repo = _ref.read(notificationRepositoryProvider);
    state = await repo.getNotifications();
  }

  Future<void> markAsRead(String id) async {
    state = state.map((item) {
      if (item.id == id) {
        return item.copyWith(isRead: true);
      }
      return item;
    }).toList();
    await _ref.read(notificationRepositoryProvider).saveNotifications(state);
  }

  Future<void> markAllAsRead() async {
    state = state.map((item) => item.copyWith(isRead: true)).toList();
    await _ref.read(notificationRepositoryProvider).saveNotifications(state);
  }

  Future<void> toggleSaved(String id) async {
    state = state.map((item) {
      if (item.id == id) {
        return item.copyWith(isSaved: !item.isSaved);
      }
      return item;
    }).toList();
    await _ref.read(notificationRepositoryProvider).saveNotifications(state);
  }

  Future<void> deleteNotification(String id) async {
    state = state.where((item) => item.id != id).toList();
    await _ref.read(notificationRepositoryProvider).saveNotifications(state);
  }

  Future<void> addNotification(NotificationItem item) async {
    state = [item, ...state];
    await _ref.read(notificationRepositoryProvider).saveNotifications(state);
  }

  Future<void> reset() async {
    final repo = _ref.read(notificationRepositoryProvider);
    final baseNotifs = MKDummyData.notifications;
    await repo.saveNotifications(baseNotifs);
    state = baseNotifs;
  }
}

final notificationsStateProvider = StateNotifierProvider<NotificationsNotifier, List<NotificationItem>>((ref) {
  return NotificationsNotifier(ref);
});

// ── Filtered Notifications list Provider ──
final filteredNotificationsProvider = Provider<List<NotificationItem>>((ref) {
  final query = ref.watch(notificationSearchQueryProvider).toLowerCase().trim();
  final selectedCategory = ref.watch(notificationCategoryProvider);
  final allNotifications = ref.watch(notificationsStateProvider);

  List<NotificationItem> list = List.from(allNotifications);

  if (query.isNotEmpty) {
    list = list.where((item) {
      return item.title.toLowerCase().contains(query) ||
             item.titleHindi.toLowerCase().contains(query) ||
             item.body.toLowerCase().contains(query) ||
             item.bodyHindi.toLowerCase().contains(query);
    }).toList();
  }

  if (selectedCategory != null) {
    list = list.where((item) => item.category == selectedCategory).toList();
  }

  return list;
});
