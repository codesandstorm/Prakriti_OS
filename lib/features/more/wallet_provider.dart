import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/core/network/sync_engine.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';

// ── Search & Filter State Providers ──
final walletSearchQueryProvider = StateProvider<String>((ref) => '');
final walletCategoryProvider = StateProvider<String?>((ref) => null); // Soil, Tree, Water, Carbon

// ── Wallet Ledger State Notifier ──
class WalletNotifier extends StateNotifier<List<TransactionItem>> {
  final Ref _ref;

  WalletNotifier(this._ref) : super([]) {
    initialize();
  }

  Future<void> initialize() async {
    final repo = _ref.read(walletRepositoryProvider);
    state = await repo.getTransactions();
  }

  Future<void> addTransaction(TransactionItem item) async {
    state = [item, ...state];
    await _ref.read(walletRepositoryProvider).saveTransactions(state);
  }

  Future<void> reset() async {
    final repo = _ref.read(walletRepositoryProvider);
    final baseTxs = MKDummyData.walletTransactions;
    await repo.saveTransactions(baseTxs);
    state = baseTxs;
  }
}

final walletTransactionsProvider = StateNotifierProvider<WalletNotifier, List<TransactionItem>>((ref) {
  return WalletNotifier(ref);
});

// ── Wallet Balance Notifier ──
class WalletBalanceNotifier extends StateNotifier<int> {
  final Ref _ref;

  WalletBalanceNotifier(this._ref) : super(245) {
    initialize();
  }

  Future<void> initialize() async {
    final repo = _ref.read(walletRepositoryProvider);
    state = await repo.getBalance();
  }

  Future<void> addCredits(int amount) async {
    state = state + amount;
    await _ref.read(walletRepositoryProvider).saveBalance(state);
  }

  Future<void> reset() async {
    final repo = _ref.read(walletRepositoryProvider);
    await repo.saveBalance(245);
    state = 245;
  }
}

final walletBalanceProvider = StateNotifierProvider<WalletBalanceNotifier, int>((ref) {
  return WalletBalanceNotifier(ref);
});

// ── Filtered Wallet Transactions list Provider ──
final filteredTransactionsProvider = Provider<List<TransactionItem>>((ref) {
  final query = ref.watch(walletSearchQueryProvider).toLowerCase().trim();
  final selectedCategory = ref.watch(walletCategoryProvider);
  final allTransactions = ref.watch(walletTransactionsProvider);

  List<TransactionItem> list = List.from(allTransactions);

  if (query.isNotEmpty) {
    list = list.where((tx) {
      return tx.title.toLowerCase().contains(query) ||
             tx.titleHindi.toLowerCase().contains(query) ||
             tx.id.toLowerCase().contains(query);
    }).toList();
  }

  if (selectedCategory != null) {
    list = list.where((tx) => tx.category == selectedCategory).toList();
  }

  return list;
});
