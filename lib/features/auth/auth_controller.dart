import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mitti_khata/core/constants/app_constants.dart';

/// User roles in Mitti Khata
enum UserRole {
  farmer,
  officer,
  demo,
  unknown,
}

/// Demo personas from the Product Bible
class DemoPersona {
  final String id;
  final String name;
  final String nameHindi;
  final String role;
  final String district;
  final String landArea;
  final int praktitiScore;
  final int credits;
  final String avatarInitials;

  const DemoPersona({
    required this.id,
    required this.name,
    required this.nameHindi,
    required this.role,
    required this.district,
    required this.landArea,
    required this.praktitiScore,
    required this.credits,
    required this.avatarInitials,
  });
}

/// Mock Authentication Controller
/// Manages auth state without real backend integration.
/// Fully replaceable with real auth in future phases.
class AuthController extends ChangeNotifier {
  // ─────────────────────────────────────────────
  // State
  // ─────────────────────────────────────────────
  bool _isAuthenticated = false;
  bool _isOnboarded = false;
  bool _isLoading = false;
  UserRole _userRole = UserRole.unknown;
  String _userName = '';
  String _userId = '';
  String _phoneNumber = '';
  bool _isDemoMode = false;
  DemoPersona? _selectedPersona;

  // ─────────────────────────────────────────────
  // Getters
  // ─────────────────────────────────────────────
  bool get isAuthenticated => _isAuthenticated;
  bool get isOnboarded => _isOnboarded;
  bool get isLoading => _isLoading;
  UserRole get userRole => _userRole;
  String get userName => _userName;
  String get userId => _userId;
  String get phoneNumber => _phoneNumber;
  bool get isDemoMode => _isDemoMode;
  DemoPersona? get selectedPersona => _selectedPersona;
  bool get isFarmer => _userRole == UserRole.farmer || _userRole == UserRole.demo;
  bool get isOfficer => _userRole == UserRole.officer;

  // ─────────────────────────────────────────────
  // Demo Personas (from Product Bible)
  // ─────────────────────────────────────────────
  static const List<DemoPersona> demoPersonas = [
    DemoPersona(
      id: 'demo_farmer_1',
      name: 'Ramkishan Patel',
      nameHindi: 'रामकिशन पटेल',
      role: 'Farmer',
      district: 'Harda District, MP',
      landArea: '1.5 Hectares',
      praktitiScore: 73,
      credits: 245,
      avatarInitials: 'RP',
    ),
    DemoPersona(
      id: 'demo_officer_1',
      name: 'Rajesh Kumar',
      nameHindi: 'राजेश कुमार',
      role: 'Block Agriculture Officer',
      district: 'Harda Block, MP',
      landArea: '5 Gram Panchayats',
      praktitiScore: 0,
      credits: 0,
      avatarInitials: 'RK',
    ),
    DemoPersona(
      id: 'demo_farmer_2',
      name: 'Savitri Devi',
      nameHindi: 'सावित्री देवी',
      role: 'Woman Farmer',
      district: 'Harda District, MP',
      landArea: '0.8 Hectares',
      praktitiScore: 61,
      credits: 128,
      avatarInitials: 'SD',
    ),
  ];

  // ─────────────────────────────────────────────
  // Initialize from SharedPreferences
  // ─────────────────────────────────────────────
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _isOnboarded = prefs.getBool(MKConstants.keyIsOnboarded) ?? false;
    _isAuthenticated = prefs.getBool(MKConstants.keyIsAuthenticated) ?? false;
    final roleStr = prefs.getString(MKConstants.keyUserRole) ?? 'unknown';
    _userRole = UserRole.values.firstWhere(
      (r) => r.name == roleStr,
      orElse: () => UserRole.unknown,
    );
    _userName = prefs.getString(MKConstants.keyUserName) ?? '';
    _userId = prefs.getString(MKConstants.keyUserId) ?? '';
    notifyListeners();
  }

  // ─────────────────────────────────────────────
  // Complete Onboarding
  // ─────────────────────────────────────────────
  Future<void> completeOnboarding() async {
    _isOnboarded = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(MKConstants.keyIsOnboarded, true);
    notifyListeners();
  }

  // ─────────────────────────────────────────────
  // Farmer Login (Mock — Aadhaar/Phone)
  // ─────────────────────────────────────────────
  Future<void> farmerLoginWithPhone(String phone) async {
    _isLoading = true;
    notifyListeners();
    _phoneNumber = phone;
    // Mock: simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    _isLoading = false;
    notifyListeners();
  }

  // ─────────────────────────────────────────────
  // Verify OTP (Mock — always succeeds)
  // ─────────────────────────────────────────────
  Future<bool> verifyOtp(String otp) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 1000));
    _isLoading = false;

    // Mock: any 6-digit OTP is valid
    if (otp.length == 6) {
      _isAuthenticated = true;
      _userRole = UserRole.farmer;
      _userName = 'Ramkishan Patel';
      _userId = 'MK_FARMER_001';
      await _persistAuth();
      notifyListeners();
      return true;
    }
    notifyListeners();
    return false;
  }

  // ─────────────────────────────────────────────
  // Officer Login (Mock)
  // ─────────────────────────────────────────────
  Future<bool> officerLogin({
    required String officerId,
    required String pin,
  }) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 1000));
    _isLoading = false;

    // Mock: fixed credentials
    if (officerId.isNotEmpty && pin.length >= 4) {
      _isAuthenticated = true;
      _userRole = UserRole.officer;
      _userName = 'Rajesh Kumar';
      _userId = 'MK_OFFICER_001';
      await _persistAuth();
      notifyListeners();
      return true;
    }
    notifyListeners();
    return false;
  }

  // ─────────────────────────────────────────────
  // Demo Login
  // ─────────────────────────────────────────────
  Future<void> loginAsDemo(DemoPersona persona) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 500));
    _isAuthenticated = true;
    _isDemoMode = true;
    _selectedPersona = persona;
    _userName = persona.name;
    _userId = persona.id;
    _userRole = persona.role.contains('Officer')
        ? UserRole.officer
        : UserRole.demo;
    _isLoading = false;
    await _persistAuth();
    notifyListeners();
  }

  // ─────────────────────────────────────────────
  // Logout
  // ─────────────────────────────────────────────
  Future<void> logout() async {
    _isAuthenticated = false;
    _isDemoMode = false;
    _selectedPersona = null;
    _userRole = UserRole.unknown;
    _userName = '';
    _userId = '';
    _phoneNumber = '';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(MKConstants.keyIsAuthenticated, false);
    await prefs.remove(MKConstants.keyUserRole);
    await prefs.remove(MKConstants.keyUserName);
    await prefs.remove(MKConstants.keyUserId);
    notifyListeners();
  }

  // ─────────────────────────────────────────────
  // Private: Persist auth state
  // ─────────────────────────────────────────────
  Future<void> _persistAuth() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(MKConstants.keyIsAuthenticated, _isAuthenticated);
    await prefs.setString(MKConstants.keyUserRole, _userRole.name);
    await prefs.setString(MKConstants.keyUserName, _userName);
    await prefs.setString(MKConstants.keyUserId, _userId);
  }
}
