import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';
import '../network/api_client.dart';

class ProfileRepository {
  final ApiClient apiClient;
  static const _profileKey = 'mk_p9_farmer_profile';

  ProfileRepository({required this.apiClient});

  Future<FarmerProfile> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final localStr = prefs.getString(_profileKey);
    if (localStr != null) {
      try {
        return FarmerProfile.fromJson(jsonDecode(localStr) as Map<String, dynamic>);
      } catch (_) {}
    }
    // Fallback to default mock profile
    return const FarmerProfile();
  }

  Future<void> saveProfile(FarmerProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, jsonEncode(profile.toJson()));

    // Simulate API upload
    try {
      await apiClient.post('/profile/update', profile.toJson());
    } catch (_) {
      // Offline fallback: save profile locally, sync engine will catch up later if autoSync is on
    }
  }
}
