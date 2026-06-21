/// Mitti Khata App-Wide Constants
abstract class MKConstants {
  // ─────────────────────────────────────────────
  // App Identity
  // ─────────────────────────────────────────────
  static const String appName = 'Mitti Khata';
  static const String appNameHindi = 'मिट्टी खाता';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Your Land\'s Environmental Passport';
  static const String appTaglineHindi = 'आपकी ज़मीन का पर्यावरण पासपोर्ट';

  // ─────────────────────────────────────────────
  // Government Identity
  // ─────────────────────────────────────────────
  static const String orgMP = 'Government of Madhya Pradesh';
  static const String orgMeitY = 'Ministry of Electronics & IT';
  static const String orgNitiAayog = 'NITI Aayog';
  static const String orgFullHindi = 'मध्य प्रदेश सरकार';

  // ─────────────────────────────────────────────
  // Prakriti ID Format
  // ─────────────────────────────────────────────
  static const String prakritIdPrefix = 'MP';
  static const String prakritIdFormat = 'MP.{DISTRICT}.{YEAR}.{SEQUENCE}';

  // ─────────────────────────────────────────────
  // Score Ranges (Prakriti Score)
  // ─────────────────────────────────────────────
  static const int scoreCriticalMax = 40;
  static const int scoreWarningMax = 60;
  static const int scoreCautionMax = 75;
  static const int scoreGoodMax = 90;
  static const int scoreExcellentMax = 100;

  // ─────────────────────────────────────────────
  // Credits
  // ─────────────────────────────────────────────
  static const int creditsPerTreePlanted = 4;
  static const int creditsZeroBurning = 50; // per month
  static const int creditsSoilTestComplete = 100;
  static const int creditsPondBuilt = 80;
  static const double creditToRupeeRate = 0.5; // 1 credit = ₹0.50

  // ─────────────────────────────────────────────
  // Pension
  // ─────────────────────────────────────────────
  static const int pensionUnitsPerCreditSaved = 1;
  static const double pensionRupeePerUnit = 0.10; // ₹0.10/unit/month

  // ─────────────────────────────────────────────
  // Sync
  // ─────────────────────────────────────────────
  static const int syncIntervalMinutes = 30;
  static const int offlineCacheDays = 30;

  // ─────────────────────────────────────────────
  // Animation Durations
  // ─────────────────────────────────────────────
  static const Duration animFast = Duration(milliseconds: 150);
  static const Duration animNormal = Duration(milliseconds: 300);
  static const Duration animSlow = Duration(milliseconds: 500);
  static const Duration animVerySlow = Duration(milliseconds: 800);
  static const Duration splashDuration = Duration(milliseconds: 2500);

  // ─────────────────────────────────────────────
  // SharedPreferences Keys
  // ─────────────────────────────────────────────
  static const String keyIsOnboarded = 'mk_is_onboarded';
  static const String keyIsAuthenticated = 'mk_is_authenticated';
  static const String keyUserRole = 'mk_user_role';
  static const String keyUserName = 'mk_user_name';
  static const String keyUserId = 'mk_user_id';
  static const String keyLanguage = 'mk_language';
  static const String keyDarkMode = 'mk_dark_mode';
  static const String keyFontSizeScale = 'mk_font_size_scale';

  // ─────────────────────────────────────────────
  // Supported Languages
  // ─────────────────────────────────────────────
  static const List<Map<String, String>> supportedLanguages = [
    {'code': 'hi', 'name': 'हिंदी', 'nameEn': 'Hindi'},
    {'code': 'en', 'name': 'English', 'nameEn': 'English'},
    {'code': 'mr', 'name': 'मराठी', 'nameEn': 'Marathi'},
    {'code': 'bn', 'name': 'বাংলা', 'nameEn': 'Bengali'},
  ];
}
