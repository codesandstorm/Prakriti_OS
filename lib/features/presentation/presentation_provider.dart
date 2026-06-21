import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Presentation state model
class PresentationState {
  final bool isActive;
  final int currentSlide;

  const PresentationState({
    this.isActive = false,
    this.currentSlide = 0,
  });

  PresentationState copyWith({
    bool? isActive,
    int? currentSlide,
  }) {
    return PresentationState(
      isActive: isActive ?? this.isActive,
      currentSlide: currentSlide ?? this.currentSlide,
    );
  }
}

/// Presentation mode notifier managing executive demo deck slides
class PresentationNotifier extends StateNotifier<PresentationState> {
  PresentationNotifier() : super(const PresentationState());

  void setPresentationMode(bool active) {
    state = state.copyWith(isActive: active);
  }

  void setSlide(int slideIndex) {
    state = state.copyWith(currentSlide: slideIndex);
  }

  void reset() {
    state = const PresentationState();
  }
}

final presentationProvider = StateNotifierProvider<PresentationNotifier, PresentationState>((ref) {
  return PresentationNotifier();
});
