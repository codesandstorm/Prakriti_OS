import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';
import 'api_client.dart';
import '../repositories/repositories.dart';
import '../services/connectivity_service.dart';

final syncProgressProvider = StateProvider<bool>((ref) => false);

class SyncEngine {
  final Ref _ref;
  final ApiClient apiClient;
  static const _queueKey = 'mk_p9_sync_queue';

  SyncEngine(this._ref, {required this.apiClient});

  Future<List<OfflineSyncItem>> getQueue() async {
    final prefs = await SharedPreferences.getInstance();
    final localStr = prefs.getString(_queueKey);
    if (localStr != null) {
      final List dec = jsonDecode(localStr);
      return dec.map((e) => OfflineSyncItem.fromJson(e as Map<String, dynamic>)).toList();
    }
    return [];
  }

  Future<void> _saveQueue(List<OfflineSyncItem> queue) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_queueKey, jsonEncode(queue.map((e) => e.toJson()).toList()));
  }

  Future<void> addSyncAction(SyncActionType type, Map<String, dynamic> payload) async {
    final newItem = OfflineSyncItem(
      id: 'SYNC-${DateTime.now().millisecondsSinceEpoch}',
      actionType: type,
      payload: payload,
      timestamp: DateTime.now(),
    );

    final queue = await getQueue();
    queue.add(newItem);
    await _saveQueue(queue);

    // If online, immediately trigger sync
    final connectivity = _ref.read(connectivityProvider);
    if (connectivity == MKConnectivityState.connected) {
      await syncPendingQueue();
    }
  }

  Future<void> syncPendingQueue() async {
    final connectivity = _ref.read(connectivityProvider);
    if (connectivity != MKConnectivityState.connected) return;

    final queue = await getQueue();
    final pending = queue.where((item) => !item.isSynced).toList();
    if (pending.isEmpty) return;

    _ref.read(syncProgressProvider.notifier).state = true;
    print('[SYNC] Starting background sync of ${pending.length} items...');

    // Simulate network latency & synchronization processing
    await Future.delayed(const Duration(seconds: 2));

    for (final item in pending) {
      try {
        // Post details to government APIs
        await apiClient.post('/sync/action', {
          'actionId': item.id,
          'type': item.actionType.name,
          'payload': item.payload,
          'timestamp': item.timestamp.toIso8601String(),
        });
        
        // Mark item as synced
        final index = queue.indexWhere((q) => q.id == item.id);
        if (index != -1) {
          queue[index] = queue[index].copyWith(isSynced: true);
        }
      } catch (e) {
        print('[SYNC] Failed syncing item ${item.id}: $e');
        // Conflict resolution: if retry fails, keep in queue for next sync run
      }
    }

    // Clean up successfully synced items from queue
    queue.removeWhere((item) => item.isSynced);
    await _saveQueue(queue);

    _ref.read(syncProgressProvider.notifier).state = false;
    print('[SYNC] Background sync complete.');
  }
}

// Global Providers for Repositories and Sync Engine
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final client = ref.watch(apiClientProvider);
  return ProfileRepository(apiClient: client);
});

final landRepositoryProvider = Provider<LandRepository>((ref) {
  final client = ref.watch(apiClientProvider);
  return LandRepository(apiClient: client);
});

final schemesRepositoryProvider = Provider<SchemesRepository>((ref) {
  final client = ref.watch(apiClientProvider);
  return SchemesRepository(apiClient: client);
});

final walletRepositoryProvider = Provider<WalletRepository>((ref) {
  final client = ref.watch(apiClientProvider);
  return WalletRepository(apiClient: client);
});

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  final client = ref.watch(apiClientProvider);
  return NotificationRepository(apiClient: client);
});

final syncEngineProvider = Provider<SyncEngine>((ref) {
  final client = ref.watch(apiClientProvider);
  return SyncEngine(ref, apiClient: client);
});
