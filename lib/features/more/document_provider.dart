import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/core/network/sync_engine.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';

// Document Vault provider to search, favorite, and manage certificates and reports
class DocumentVaultNotifier extends StateNotifier<List<EnvironmentalReport>> {
  final Ref _ref;

  DocumentVaultNotifier(this._ref) : super([]) {
    initialize();
  }

  Future<void> initialize() async {
    final repo = _ref.read(landRepositoryProvider);
    state = await repo.getReports();
  }

  Future<void> toggleFavorite(String id) async {
    state = state.map((doc) {
      if (doc.id == id) {
        return doc.copyWith(isFavorite: !doc.isFavorite);
      }
      return doc;
    }).toList();
    await _ref.read(landRepositoryProvider).saveReports(state);
  }

  Future<void> addReport(EnvironmentalReport report) async {
    state = [report, ...state];
    await _ref.read(landRepositoryProvider).saveReports(state);
  }

  Future<void> reset() async {
    final repo = _ref.read(landRepositoryProvider);
    final baseReports = MKDummyData.reports;
    await repo.saveReports(baseReports);
    state = baseReports;
  }
}

final documentVaultProvider = StateNotifierProvider<DocumentVaultNotifier, List<EnvironmentalReport>>((ref) {
  return DocumentVaultNotifier(ref);
});

// Search & details providers
final docSearchQueryProvider = StateProvider<String>((ref) => '');
final docFavoriteFilterProvider = StateProvider<bool>((ref) => false);
final docTypeFilterProvider = StateProvider<String?>((ref) => null);

final filteredDocumentsProvider = Provider<List<EnvironmentalReport>>((ref) {
  final query = ref.watch(docSearchQueryProvider).toLowerCase().trim();
  final onlyFavorites = ref.watch(docFavoriteFilterProvider);
  final category = ref.watch(docTypeFilterProvider);
  final allDocs = ref.watch(documentVaultProvider);

  List<EnvironmentalReport> list = List.from(allDocs);

  if (onlyFavorites) {
    list = list.where((doc) => doc.isFavorite).toList();
  }

  if (query.isNotEmpty) {
    list = list.where((doc) {
      return doc.title.toLowerCase().contains(query) ||
             doc.titleHindi.toLowerCase().contains(query) ||
             doc.surveyNumber.toLowerCase().contains(query) ||
             (doc.ocrText?.toLowerCase().contains(query) ?? false);
    }).toList();
  }

  if (category != null) {
    list = list.where((doc) => doc.type == category).toList();
  }

  return list;
});
