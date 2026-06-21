import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';
import '../network/api_client.dart';
import '../../core/constants/dummy_data.dart';

class SchemesRepository {
  final ApiClient apiClient;
  static const _schemesKey = 'mk_p9_schemes';

  SchemesRepository({required this.apiClient});

  Future<List<GovScheme>> getSchemes() async {
    final prefs = await SharedPreferences.getInstance();
    final localStr = prefs.getString(_schemesKey);
    if (localStr != null) {
      final List dec = jsonDecode(localStr);
      return dec.map((e) => GovScheme.fromJson(e as Map<String, dynamic>)).toList();
    }
    final list = MKDummyData.govSchemes;
    await saveSchemes(list);
    return list;
  }

  Future<void> saveSchemes(List<GovScheme> list) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_schemesKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }
}
