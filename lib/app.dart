import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/theme/app_theme.dart';
import 'core/routing/app_router.dart';

/// Mitti Khata Application Root
/// MaterialApp.router with Material 3 theme, GoRouter, and Provider.
class MittiKhataApp extends StatefulWidget {
  const MittiKhataApp({super.key});

  @override
  State<MittiKhataApp> createState() => _MittiKhataAppState();
}

class _MittiKhataAppState extends State<MittiKhataApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final router = MKRouter.createRouter(context);

    return MaterialApp.router(
      // ── Identity ──
      title: 'Mitti Khata',
      debugShowCheckedModeBanner: false,

      // ── Routing ──
      routerConfig: router,

      // ── Theme ──
      theme: MKTheme.light,
      darkTheme: MKTheme.dark,
      themeMode: ThemeMode.system,

      // ── Localization ──
      locale: const Locale('hi', 'IN'),
      supportedLocales: const [
        Locale('hi', 'IN'),
        Locale('en', 'IN'),
        Locale('mr', 'IN'),
      ],
      localizationsDelegates: const [
        // Standard Material localizations delegates
        ...GlobalMaterialLocalizations.delegates,
      ],

      // ── Builder: applies global padding / safe area overrides ──
      builder: (context, child) {
        // Ensure text doesn't scale beyond 1.3x for accessibility
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(
              MediaQuery.of(context).textScaler.scale(1.0).clamp(0.8, 1.3),
            ),
          ),
          child: child!,
        );
      },
    );
  }
}
