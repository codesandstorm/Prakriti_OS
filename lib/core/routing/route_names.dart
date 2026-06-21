/// Mitti Khata Route Name Constants
abstract class MKRoutes {
  // ─────────────────────────────────────────────
  // Root
  // ─────────────────────────────────────────────
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String presentation = '/presentation';

  // ─────────────────────────────────────────────
  // Authentication
  // ─────────────────────────────────────────────
  static const String login = '/login';
  static const String farmerLogin = '/login/farmer';
  static const String officerLogin = '/login/officer';
  static const String demoLogin = '/login/demo';
  static const String otp = '/login/otp';

  // ─────────────────────────────────────────────
  // App Shell (protected)
  // ─────────────────────────────────────────────
  static const String shell = '/app';
  static const String home = '/app/home';
  static const String lands = '/app/lands';
  static const String timeline = '/app/timeline';
  static const String aiAdvisor = '/app/ai';
  static const String more = '/app/more';

  // ─────────────────────────────────────────────
  // Settings
  // ─────────────────────────────────────────────
  static const String settings = '/app/settings';
  static const String notifications = '/app/notifications';

  // ─────────────────────────────────────────────
  // Land Detail (nested)
  // ─────────────────────────────────────────────
  static const String landDetail = '/app/lands/:landId';

  // ─────────────────────────────────────────────
  // Environmental Economy (nested / more)
  // ─────────────────────────────────────────────
  static const String walletDetails = '/app/more/wallet';
  static const String pensionSimulator = '/app/more/pension';
  static const String govSchemes = '/app/more/schemes';
  static const String documentVault = '/app/more/documents';
  static const String certificateGenerator = '/app/more/certificates';
  static const String education = '/app/more/education';

  // ─────────────────────────────────────────────
  // Phase 7 — Farmer Identity & Settings
  // ─────────────────────────────────────────────
  static const String farmerProfile = '/app/profile';
  static const String farmerIdCard = '/app/profile/id-card';
  static const String helpSupport = '/app/more/help';
}

