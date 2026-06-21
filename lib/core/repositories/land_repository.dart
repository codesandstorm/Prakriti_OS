import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';
import '../network/api_client.dart';
import '../../core/constants/dummy_data.dart';

class LandRepository {
  final ApiClient apiClient;
  static const _landsKey = 'mk_p9_lands';
  static const _eventsKey = 'mk_p9_events';
  static const _reportsKey = 'mk_p9_reports';

  LandRepository({required this.apiClient});

  Future<List<LandHolding>> getLands() async {
    final prefs = await SharedPreferences.getInstance();
    final localStr = prefs.getString(_landsKey);
    if (localStr != null) {
      final List dec = jsonDecode(localStr);
      return dec.map((e) => LandHolding.fromJson(e as Map<String, dynamic>)).toList();
    }
    // Fallback to base dummy data
    final list = MKDummyData.lands;
    await saveLands(list);
    return list;
  }

  Future<void> saveLands(List<LandHolding> list) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_landsKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }

  Future<List<LandJourneyEvent>> getEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final localStr = prefs.getString(_eventsKey);
    if (localStr != null) {
      final List dec = jsonDecode(localStr);
      return dec.map((e) => LandJourneyEvent.fromJson(e as Map<String, dynamic>)).toList();
    }
    final list = MKDummyData.timelineEvents;
    await saveEvents(list);
    return list;
  }

  Future<void> saveEvents(List<LandJourneyEvent> list) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_eventsKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }

  Future<List<EnvironmentalReport>> getReports() async {
    final prefs = await SharedPreferences.getInstance();
    final localStr = prefs.getString(_reportsKey);
    if (localStr != null) {
      final List dec = jsonDecode(localStr);
      return dec.map((e) => EnvironmentalReport.fromJson(e as Map<String, dynamic>)).toList();
    }
    final list = MKDummyData.reports;
    await saveReports(list);
    return list;
  }

  Future<void> saveReports(List<EnvironmentalReport> list) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_reportsKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }
}
