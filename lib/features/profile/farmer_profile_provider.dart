import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/models/models.dart';
import '../../core/network/sync_engine.dart';

class FarmerProfileNotifier extends StateNotifier<FarmerProfile> {
  final Ref _ref;

  FarmerProfileNotifier(this._ref) : super(const FarmerProfile()) {
    initialize();
  }

  Future<void> initialize() async {
    final repo = _ref.read(profileRepositoryProvider);
    state = await repo.getProfile();
  }

  Future<void> updateLanguage(String code, String name) async {
    state = state.copyWith(languageCode: code, languageName: name);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateDarkMode(bool value) async {
    state = state.copyWith(isDarkMode: value);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateFontScale(int index) async {
    state = state.copyWith(fontScaleIndex: index);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateNotificationsEnabled(bool value) async {
    state = state.copyWith(notificationsEnabled: value);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateWeeklyDigest(bool value) async {
    state = state.copyWith(weeklyDigest: value);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateEnvironmentalAlerts(bool value) async {
    state = state.copyWith(environmentalAlerts: value);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateSchemeAlerts(bool value) async {
    state = state.copyWith(schemeAlerts: value);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateSyncAlerts(bool value) async {
    state = state.copyWith(syncAlerts: value);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateAiLanguage(String lang) async {
    state = state.copyWith(aiLanguage: lang);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateAiVoice(bool value) async {
    state = state.copyWith(aiVoiceEnabled: value);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateAiContextDepth(String depth) async {
    state = state.copyWith(aiContextDepth: depth);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateAiUsePersonalData(bool value) async {
    state = state.copyWith(aiUsePersonalData: value);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateDataSharing(bool value) async {
    state = state.copyWith(dataSharedWithGovt: value);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updateAutoSync(bool value) async {
    state = state.copyWith(autoSync: value);
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  Future<void> updatePersonalDetails({
    String? fullName,
    String? fullNameHindi,
    String? mobileNumber,
    String? village,
    String? block,
    String? district,
  }) async {
    state = state.copyWith(
      fullName: fullName,
      fullNameHindi: fullNameHindi,
      mobileNumber: mobileNumber,
      village: village,
      block: block,
      district: district,
    );
    await _ref.read(profileRepositoryProvider).saveProfile(state);
  }

  void toggleDigiLocker() {
    state = state.copyWith(digiLockerLinked: !state.digiLockerLinked);
    _ref.read(profileRepositoryProvider).saveProfile(state);
  }
}

final farmerProfileProvider =
    StateNotifierProvider<FarmerProfileNotifier, FarmerProfile>((ref) {
  return FarmerProfileNotifier(ref);
});
