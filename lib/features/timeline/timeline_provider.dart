import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/core/network/sync_engine.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';

class TimelineEventsNotifier extends StateNotifier<List<LandJourneyEvent>> {
  final Ref _ref;

  TimelineEventsNotifier(this._ref) : super([]) {
    initialize();
  }

  Future<void> initialize() async {
    final repo = _ref.read(landRepositoryProvider);
    state = await repo.getEvents();
  }

  Future<void> addEvent(LandJourneyEvent event) async {
    state = [event, ...state];
    await _ref.read(landRepositoryProvider).saveEvents(state);
  }

  Future<void> verifyEvent(String id, String officerName) async {
    state = state.map((ev) {
      if (ev.id == id) {
        return ev.copyWith(
          officerName: officerName,
          verificationStatus: 'Verified',
        );
      }
      return ev;
    }).toList();
    await _ref.read(landRepositoryProvider).saveEvents(state);
  }

  Future<void> reset() async {
    final repo = _ref.read(landRepositoryProvider);
    final baseEvents = MKDummyData.timelineEvents;
    await repo.saveEvents(baseEvents);
    state = baseEvents;
  }
}

final timelineEventsProvider = StateNotifierProvider<TimelineEventsNotifier, List<LandJourneyEvent>>((ref) {
  return TimelineEventsNotifier(ref);
});
