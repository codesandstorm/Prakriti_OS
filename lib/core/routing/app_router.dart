import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../features/auth/auth_controller.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/farmer_login_screen.dart';
import '../../features/auth/officer_login_screen.dart';
import '../../features/auth/demo_login_screen.dart';
import '../../features/auth/otp_screen.dart';
import '../../features/shell/app_shell.dart';
import '../../features/home/home_screen.dart';
import '../../features/lands/lands_screen.dart';
import '../../features/lands/passport_detail_screen.dart';
import '../../features/timeline/timeline_screen.dart';
import '../../features/ai_advisor/ai_advisor_screen.dart';
import '../../features/more/more_screen.dart';
import '../../features/more/wallet_details_screen.dart';
import '../../features/more/pension_simulator_screen.dart';
import '../../features/more/schemes_screen.dart';
import '../../features/more/document_vault_screen.dart';
import '../../features/more/certificate_generator_screen.dart';
import '../../features/more/education_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/notifications/notification_center_screen.dart';
import '../../features/presentation/presentation_screen.dart';
import '../../features/profile/farmer_profile_screen.dart';
import '../../features/profile/farmer_id_card_screen.dart';
import '../../features/profile/help_support_screen.dart';
import 'route_names.dart';

/// Custom fade-through page transition builder for Material Motion compliance
CustomTransitionPage<T> _buildFadeThroughPage<T>({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 300),
    reverseTransitionDuration: const Duration(milliseconds: 250),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: const Interval(0.0, 1.0, curve: Curves.easeInOut),
        ),
        child: child,
      );
    },
  );
}

/// Mitti Khata GoRouter Configuration
/// - Splash → Onboarding (first time) → Login → App Shell
/// - Auth guard protects all /app/* routes
/// - Shell route preserves tab state
class MKRouter {
  static GoRouter createRouter(BuildContext context) {
    final authController = context.read<AuthController>();

    return GoRouter(
      initialLocation: MKRoutes.splash,
      debugLogDiagnostics: false,
      redirect: (context, state) {
        final isAuthenticated = authController.isAuthenticated;
        final isOnboarded = authController.isOnboarded;
        final location = state.matchedLocation;

        // Splash and Presentation screens — always allowed
        if (location == MKRoutes.splash || location == MKRoutes.presentation) return null;

        // Onboarding — only if not yet onboarded
        if (!isOnboarded && location != MKRoutes.onboarding) {
          return MKRoutes.onboarding;
        }

        // Auth routes — redirect to home if already authenticated
        final isAuthRoute = location.startsWith('/login');
        if (isAuthenticated && isAuthRoute) {
          return MKRoutes.home;
        }

        // Protected routes — redirect to login if not authenticated
        final isProtectedRoute = location.startsWith('/app');
        if (!isAuthenticated && isProtectedRoute) {
          return MKRoutes.login;
        }

        return null;
      },
      refreshListenable: authController,
      routes: [
        // ── Splash ──
        GoRoute(
          path: MKRoutes.splash,
          name: 'splash',
          pageBuilder: (context, state) => _buildFadeThroughPage(
            state: state,
            child: const SplashScreen(),
          ),
        ),

        // ── Onboarding ──
        GoRoute(
          path: MKRoutes.onboarding,
          name: 'onboarding',
          pageBuilder: (context, state) => _buildFadeThroughPage(
            state: state,
            child: const OnboardingScreen(),
          ),
        ),

        // ── Presentation Deck ──
        GoRoute(
          path: MKRoutes.presentation,
          name: 'presentation',
          pageBuilder: (context, state) => _buildFadeThroughPage(
            state: state,
            child: const PresentationScreen(),
          ),
        ),

        // ── Login ──
        GoRoute(
          path: MKRoutes.login,
          name: 'login',
          pageBuilder: (context, state) => _buildFadeThroughPage(
            state: state,
            child: const LoginScreen(),
          ),
          routes: [
            GoRoute(
              path: 'farmer',
              name: 'farmer_login',
              pageBuilder: (context, state) => _buildFadeThroughPage(
                state: state,
                child: const FarmerLoginScreen(),
              ),
            ),
            GoRoute(
              path: 'officer',
              name: 'officer_login',
              pageBuilder: (context, state) => _buildFadeThroughPage(
                state: state,
                child: const OfficerLoginScreen(),
              ),
            ),
            GoRoute(
              path: 'demo',
              name: 'demo_login',
              pageBuilder: (context, state) => _buildFadeThroughPage(
                state: state,
                child: const DemoLoginScreen(),
              ),
            ),
            GoRoute(
              path: 'otp',
              name: 'otp',
              pageBuilder: (context, state) {
                final phone = state.uri.queryParameters['phone'] ?? '';
                return _buildFadeThroughPage(
                  state: state,
                  child: OtpScreen(phone: phone),
                );
              },
            ),
          ],
        ),

        // ── App Shell (with Bottom Nav) ──
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return AppShell(navigationShell: navigationShell);
          },
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: MKRoutes.home,
                  name: 'home',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const HomeScreen(),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: MKRoutes.lands,
                  name: 'lands',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const LandsScreen(),
                  ),
                  routes: [
                    GoRoute(
                      path: ':landId',
                      name: 'land_detail',
                      pageBuilder: (context, state) => _buildFadeThroughPage(
                        state: state,
                        child: const PassportDetailScreen(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: MKRoutes.timeline,
                  name: 'timeline',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const TimelineScreen(),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: MKRoutes.aiAdvisor,
                  name: 'ai_advisor',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const AiAdvisorScreen(),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: MKRoutes.more,
                  name: 'more',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const MoreScreen(),
                  ),
                ),
                GoRoute(
                  path: MKRoutes.settings,
                  name: 'settings',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const SettingsScreen(),
                  ),
                ),
                GoRoute(
                  path: MKRoutes.notifications,
                  name: 'notifications',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const NotificationCenterScreen(),
                  ),
                ),
                GoRoute(
                  path: MKRoutes.walletDetails,
                  name: 'wallet_details',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const WalletDetailsScreen(),
                  ),
                ),
                GoRoute(
                  path: MKRoutes.pensionSimulator,
                  name: 'pension_simulator',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const PensionSimulatorScreen(),
                  ),
                ),
                GoRoute(
                  path: MKRoutes.govSchemes,
                  name: 'gov_schemes',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const GovSchemesScreen(),
                  ),
                ),
                GoRoute(
                  path: MKRoutes.documentVault,
                  name: 'document_vault',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const DocumentVaultScreen(),
                  ),
                ),
                GoRoute(
                  path: MKRoutes.certificateGenerator,
                  name: 'certificate_generator',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const CertificateGeneratorScreen(),
                  ),
                ),
                GoRoute(
                  path: MKRoutes.education,
                  name: 'education',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const EducationScreen(),
                  ),
                ),
                GoRoute(
                  path: MKRoutes.helpSupport,
                  name: 'help_support',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const HelpSupportScreen(),
                  ),
                ),
                GoRoute(
                  path: MKRoutes.farmerProfile,
                  name: 'farmer_profile',
                  pageBuilder: (context, state) => _buildFadeThroughPage(
                    state: state,
                    child: const FarmerProfileScreen(),
                  ),
                  routes: [
                    GoRoute(
                      path: 'id-card',
                      name: 'farmer_id_card',
                      pageBuilder: (context, state) => _buildFadeThroughPage(
                        state: state,
                        child: const FarmerIdCardScreen(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
