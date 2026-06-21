import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';
import 'package:mitti_khata/features/more/document_provider.dart';

/// Interactive Map Layer types
enum MapOverlayType {
  satellite,
  vegetationNDVI,
  soilMoisture,
  waterBodies,
}

// ── Map State Providers ──
final mapOverlayTypeProvider = StateProvider<MapOverlayType>((ref) => MapOverlayType.satellite);
final mapShowLegendProvider = StateProvider<bool>((ref) => true);

// ── Document Vault Providers ──
final documentSearchQueryProvider = StateProvider<String>((ref) => '');
final documentTypeFilterProvider = StateProvider<String?>((ref) => null);

// ── Document List Filtered for the Selected Land ──
final selectedLandDocumentsProvider = Provider<List<EnvironmentalReport>>((ref) {
  final selectedLand = ref.watch(selectedLandProvider);
  if (selectedLand == null) return [];

  final searchQuery = ref.watch(documentSearchQueryProvider).toLowerCase().trim();
  final typeFilter = ref.watch(documentTypeFilterProvider);
  final allReports = ref.watch(documentVaultProvider);

  List<EnvironmentalReport> list = allReports.where(
    (report) => report.landId == selectedLand.id
  ).toList();

  if (searchQuery.isNotEmpty) {
    list = list.where((report) {
      return report.title.toLowerCase().contains(searchQuery) ||
             report.titleHindi.toLowerCase().contains(searchQuery) ||
             report.type.toLowerCase().contains(searchQuery);
    }).toList();
  }

  if (typeFilter != null) {
    list = list.where((report) => report.type == typeFilter).toList();
  }

  return list;
});
