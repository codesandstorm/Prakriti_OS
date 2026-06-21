import 'package:flutter_riverpod/flutter_riverpod.dart';

class PensionSimState {
  final int treesPlanted;
  final double organicArea;
  final int pondCount;

  const PensionSimState({
    required this.treesPlanted,
    required this.organicArea,
    required this.pondCount,
  });

  PensionSimState copyWith({
    int? treesPlanted,
    double? organicArea,
    int? pondCount,
  }) {
    return PensionSimState(
      treesPlanted: treesPlanted ?? this.treesPlanted,
      organicArea: organicArea ?? this.organicArea,
      pondCount: pondCount ?? this.pondCount,
    );
  }

  // Projection logic
  double get simulatedScoreIncrease {
    // 1 point per 5 trees, 3 points per hectare organic area, 5 points per pond
    final double scoreInc = (treesPlanted / 5) + (organicArea * 3.0) + (pondCount * 5.0);
    return double.parse(scoreInc.toStringAsFixed(1));
  }

  double get simulatedCreditsEarned {
    // 15 credits per tree, 100 credits per organic hectare, 250 credits per pond
    return (treesPlanted * 15) + (organicArea * 100.0) + (pondCount * 250.0);
  }

  double get simulatedPensionIncrease {
    // ₹10 per tree, ₹80 per organic hectare, ₹150 per pond monthly pension multiplier
    final double payoutInc = (treesPlanted * 10.0) + (organicArea * 80.0) + (pondCount * 150.0);
    return double.parse(payoutInc.toStringAsFixed(1));
  }
}

class PensionSimNotifier extends StateNotifier<PensionSimState> {
  PensionSimNotifier() : super(const PensionSimState(
    treesPlanted: 10,
    organicArea: 1.0,
    pondCount: 0,
  ));

  void updateTrees(int count) {
    state = state.copyWith(treesPlanted: count);
  }

  void updateOrganicArea(double hectares) {
    state = state.copyWith(organicArea: hectares);
  }

  void updatePonds(int count) {
    state = state.copyWith(pondCount: count);
  }

  void reset() {
    state = const PensionSimState(
      treesPlanted: 10,
      organicArea: 1.0,
      pondCount: 0,
    );
  }
}

final pensionSimProvider = StateNotifierProvider<PensionSimNotifier, PensionSimState>((ref) {
  return PensionSimNotifier();
});
