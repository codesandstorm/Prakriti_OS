import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';
import '../network/api_client.dart';
import '../../core/constants/dummy_data.dart';

class WalletRepository {
  final ApiClient apiClient;
  static const _walletKey = 'mk_p9_wallet_txs';
  static const _balanceKey = 'mk_p9_wallet_balance';

  WalletRepository({required this.apiClient});

  Future<List<TransactionItem>> getTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final localStr = prefs.getString(_walletKey);
    if (localStr != null) {
      final List dec = jsonDecode(localStr);
      return dec.map((e) => TransactionItem.fromJson(e as Map<String, dynamic>)).toList();
    }
    final list = MKDummyData.walletTransactions;
    await saveTransactions(list);
    return list;
  }

  Future<void> saveTransactions(List<TransactionItem> list) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_walletKey, jsonEncode(list.map((e) => e.toJson()).toList()));
  }

  Future<int> getBalance() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_balanceKey) ?? 245;
  }

  Future<void> saveBalance(int balance) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_balanceKey, balance);
  }
}
