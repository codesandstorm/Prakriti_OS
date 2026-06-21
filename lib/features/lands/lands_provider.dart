import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/models/models.dart';
import '../../core/network/sync_engine.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';

enum LandsSortOption {
  scoreHighToLow,
  scoreLowToHigh,
  areaLargeToSmall,
  areaSmallToLarge,
  khasraNumber,
}

// ── Search & Filter State Providers ──
final landsSearchQueryProvider = StateProvider<String>((ref) => '');
final landsSelectedVillageProvider = StateProvider<String?>((ref) => null);
final landsSelectedCropProvider = StateProvider<String?>((ref) => null);
final landsSelectedStatusProvider = StateProvider<String?>((ref) => null);
final landsSelectedVerificationProvider = StateProvider<bool?>((ref) => null);
final landsSortOptionProvider = StateProvider<LandsSortOption>((ref) => LandsSortOption.scoreHighToLow);

// ── Lands List Reactive State ──
class LandsNotifier extends StateNotifier<List<LandHolding>> {
  final Ref _ref;

  LandsNotifier(this._ref) : super([]) {
    initialize();
  }

  Future<void> initialize() async {
    final repo = _ref.read(landRepositoryProvider);
    state = await repo.getLands();
  }

  Future<void> updateSoilParameters({
    required String landId,
    required double organicCarbon,
    required double nitrogen,
    required double phosphorus,
    required double potassium,
    required double pH,
    required double waterRetention,
  }) async {
    state = state.map((l) {
      if (l.id == landId) {
        return l.copyWith(
          organicCarbon: organicCarbon,
          nitrogenLevel: nitrogen,
          phosphorusLevel: phosphorus,
          potassiumLevel: potassium,
          pHLevel: pH,
          waterRetentionIndex: waterRetention,
        );
      }
      return l;
    }).toList();
    await _ref.read(landRepositoryProvider).saveLands(state);
  }

  Future<void> updateLandScore(String landId, int newScore, double treeCover, int carbonCredits) async {
    state = state.map((l) {
      if (l.id == landId) {
        return l.copyWith(
          prakritiScore: newScore,
          environmentalStatus: newScore >= 75 ? 'Improving' : (newScore < 60 ? 'Degrading' : 'Stable'),
          treeCoverPercentage: treeCover,
          estimatedCarbonCredits: carbonCredits,
        );
      }
      return l;
    }).toList();
    await _ref.read(landRepositoryProvider).saveLands(state);
  }

  Future<void> verifyLand(String landId) async {
    state = state.map((l) {
      if (l.id == landId) {
        return l.copyWith(isVerified: true);
      }
      return l;
    }).toList();
    await _ref.read(landRepositoryProvider).saveLands(state);
  }

  Future<void> reset() async {
    state = List.from(MKDummyData.lands);
    await _ref.read(landRepositoryProvider).saveLands(state);
  }
}

final landsListProvider = StateNotifierProvider<LandsNotifier, List<LandHolding>>((ref) {
  return LandsNotifier(ref);
});

// ── Selected Land Provider ──
final selectedLandIdProvider = StateProvider<String?>((ref) => 'LND-1');

final selectedLandProvider = Provider<LandHolding?>((ref) {
  final selectedId = ref.watch(selectedLandIdProvider);
  final allLands = ref.watch(landsListProvider);
  if (selectedId == null || allLands.isEmpty) return null;
  return allLands.firstWhere(
    (l) => l.id == selectedId,
    orElse: () => allLands.first,
  );
});

// ── Filtered Lands list Provider ──
final filteredLandsProvider = Provider<List<LandHolding>>((ref) {
  final query = ref.watch(landsSearchQueryProvider).toLowerCase().trim();
  final selectedVillage = ref.watch(landsSelectedVillageProvider);
  final selectedCrop = ref.watch(landsSelectedCropProvider);
  final selectedStatus = ref.watch(landsSelectedStatusProvider);
  final selectedVerification = ref.watch(landsSelectedVerificationProvider);
  final sortOption = ref.watch(landsSortOptionProvider);
  final allLands = ref.watch(landsListProvider);

  List<LandHolding> list = List.from(allLands);

  if (query.isNotEmpty) {
    list = list.where((land) {
      return land.surveyNumber.toLowerCase().contains(query) ||
             land.village.toLowerCase().contains(query) ||
             land.primaryCrop.toLowerCase().contains(query) ||
             land.id.toLowerCase().contains(query);
    }).toList();
  }

  if (selectedVillage != null) {
    list = list.where((land) => land.village == selectedVillage).toList();
  }
  if (selectedCrop != null) {
    list = list.where((land) => land.primaryCrop == selectedCrop).toList();
  }
  if (selectedStatus != null) {
    list = list.where((land) => land.environmentalStatus == selectedStatus).toList();
  }
  if (selectedVerification != null) {
    list = list.where((land) => land.isVerified == selectedVerification).toList();
  }

  switch (sortOption) {
    case LandsSortOption.scoreHighToLow:
      list.sort((a, b) => b.prakritiScore.compareTo(a.prakritiScore));
      break;
    case LandsSortOption.scoreLowToHigh:
      list.sort((a, b) => a.prakritiScore.compareTo(b.prakritiScore));
      break;
    case LandsSortOption.areaLargeToSmall:
      list.sort((a, b) => b.areaHectares.compareTo(a.areaHectares));
      break;
    case LandsSortOption.areaSmallToLarge:
      list.sort((a, b) => a.areaHectares.compareTo(b.areaHectares));
      break;
    case LandsSortOption.khasraNumber:
      list.sort((a, b) => a.surveyNumber.compareTo(b.surveyNumber));
      break;
  }

  return list;
});
