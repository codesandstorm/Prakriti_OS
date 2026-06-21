import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/models/models.dart';
import '../../core/network/sync_engine.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';

class GovSchemesNotifier extends StateNotifier<List<GovScheme>> {
  final Ref _ref;

  GovSchemesNotifier(this._ref) : super([]) {
    initialize();
  }

  Future<void> initialize() async {
    final repo = _ref.read(schemesRepositoryProvider);
    state = await repo.getSchemes();
  }

  Future<void> applyScheme(String id) async {
    state = state.map((scheme) {
      if (scheme.id == id) {
        return scheme.copyWith(isApplied: true);
      }
      return scheme;
    }).toList();
    await _ref.read(schemesRepositoryProvider).saveSchemes(state);
    
    // Add background sync record
    await _ref.read(syncEngineProvider).addSyncAction(
      SyncActionType.applyScheme,
      {'schemeId': id},
    );
  }

  Future<void> toggleBookmark(String id) async {
    state = state.map((scheme) {
      if (scheme.id == id) {
        return scheme.copyWith(isBookmarked: !scheme.isBookmarked);
      }
      return scheme;
    }).toList();
    await _ref.read(schemesRepositoryProvider).saveSchemes(state);
  }

  Future<void> addScheme(GovScheme scheme) async {
    state = [scheme, ...state];
    await _ref.read(schemesRepositoryProvider).saveSchemes(state);
  }

  Future<void> reset() async {
    state = List.from(MKDummyData.govSchemes);
    await _ref.read(schemesRepositoryProvider).saveSchemes(state);
  }
}

final govSchemesProvider = StateNotifierProvider<GovSchemesNotifier, List<GovScheme>>((ref) {
  return GovSchemesNotifier(ref);
});

// Filter providers
final schemeFilterQueryProvider = StateProvider<String>((ref) => '');
final schemeAppliedFilterProvider = StateProvider<bool?>((ref) => null);
final schemeCategoryFilterProvider = StateProvider<String?>((ref) => null);
final schemeBookmarkedFilterProvider = StateProvider<bool>((ref) => false);

final filteredGovSchemesProvider = Provider<List<GovScheme>>((ref) {
  final query = ref.watch(schemeFilterQueryProvider).toLowerCase().trim();
  final appliedFilter = ref.watch(schemeAppliedFilterProvider);
  final categoryFilter = ref.watch(schemeCategoryFilterProvider);
  final bookmarkedOnly = ref.watch(schemeBookmarkedFilterProvider);
  final allSchemes = ref.watch(govSchemesProvider);

  List<GovScheme> list = List.from(allSchemes);

  if (query.isNotEmpty) {
    list = list.where((s) {
      return s.title.toLowerCase().contains(query) ||
             s.titleHindi.toLowerCase().contains(query) ||
             s.department.toLowerCase().contains(query) ||
             s.category.toLowerCase().contains(query);
    }).toList();
  }

  if (appliedFilter != null) {
    list = list.where((s) => s.isApplied == appliedFilter).toList();
  }

  if (categoryFilter != null) {
    list = list.where((s) => s.category == categoryFilter).toList();
  }

  if (bookmarkedOnly) {
    list = list.where((s) => s.isBookmarked).toList();
  }

  return list;
});
