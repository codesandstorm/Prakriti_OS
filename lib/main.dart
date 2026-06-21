import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide ChangeNotifierProvider;
import 'package:hive_flutter/hive_flutter.dart';
import 'app.dart';
import 'features/auth/auth_controller.dart';

/// Mitti Khata — Entry Point
/// Government of Madhya Pradesh Environmental Digital Passport
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ── Local Storage Initialization ──
  await Hive.initFlutter();

  // ── System UI ──
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // ── Orientation ──
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    // ── Riverpod Scope ──
    ProviderScope(
      child: // ── Provider tree ──
          MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => AuthController(),
          ),
        ],
        child: const MittiKhataApp(),
      ),
    ),
  );
}

