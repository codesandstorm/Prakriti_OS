import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';

class AchievementsNotifier extends StateNotifier<List<AchievementItem>> {
  static const _achKey = 'mk_p9_achievements';

  AchievementsNotifier() : super([]) {
    initialize();
  }

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final localStr = prefs.getString(_achKey);
    if (localStr != null) {
      try {
        final List dec = jsonDecode(localStr);
        state = dec.map((e) => AchievementItem.fromJson(e as Map<String, dynamic>)).toList();
        return;
      } catch (_) {}
    }
    state = List.from(MKDummyData.achievements);
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_achKey, jsonEncode(state.map((e) => e.toJson()).toList()));
  }

  Future<void> unlockAchievement(String id) async {
    state = state.map((ach) {
      if (ach.id == id) {
        return ach.copyWith(isUnlocked: true);
      }
      return ach;
    }).toList();
    await _save();
  }

  Future<void> reset() async {
    state = List.from(MKDummyData.achievements);
    await _save();
  }
}

final achievementsProvider = StateNotifierProvider<AchievementsNotifier, List<AchievementItem>>((ref) {
  return AchievementsNotifier();
});

final unlockedAchievementsProvider = Provider<List<AchievementItem>>((ref) {
  final all = ref.watch(achievementsProvider);
  return all.where((ach) => ach.isUnlocked).toList();
});
