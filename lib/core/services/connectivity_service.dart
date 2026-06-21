import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

enum MKConnectivityState {
  connected,
  workingOffline,
  syncingData,
}

class ConnectivityNotifier extends StateNotifier<MKConnectivityState> {
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  ConnectivityNotifier() : super(MKConnectivityState.connected) {
    _initConnectivity();
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  Future<void> _initConnectivity() async {
    late List<ConnectivityResult> result;
    try {
      result = await _connectivity.checkConnectivity();
    } catch (e) {
      return;
    }
    if (!mounted) return;
    _updateConnectionStatus(result);
  }

  void _updateConnectionStatus(List<ConnectivityResult> results) {
    if (results.contains(ConnectivityResult.none)) {
      state = MKConnectivityState.workingOffline;
    } else {
      if (state == MKConnectivityState.workingOffline) {
        state = MKConnectivityState.syncingData;
        Timer(const Duration(milliseconds: 2200), () {
          if (mounted) state = MKConnectivityState.connected;
        });
      } else {
        state = MKConnectivityState.connected;
      }
    }
  }

  void simulateSync() {
    if (state == MKConnectivityState.workingOffline) {
      state = MKConnectivityState.syncingData;
      Timer(const Duration(milliseconds: 2200), () {
        if (mounted) state = MKConnectivityState.connected;
      });
    }
  }
}

final connectivityProvider = StateNotifierProvider<ConnectivityNotifier, MKConnectivityState>((ref) {
  return ConnectivityNotifier();
});
