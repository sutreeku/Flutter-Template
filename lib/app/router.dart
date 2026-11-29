import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:komandor_start/features/app_config/app_config_providers.dart';
import 'package:komandor_start/features/app_config/domain/app_config.dart';
import 'package:komandor_start/features/auth/auth_providers.dart';
import 'package:komandor_start/pages/force_update/force_update_page.dart';
import 'package:komandor_start/pages/home/home_page.dart';
import 'package:komandor_start/pages/login/login_page.dart';
import 'package:komandor_start/pages/maintenance/maintenance_page.dart';
import 'package:komandor_start/pages/onboarding/onboarding_page.dart';
import 'package:komandor_start/pages/example_signup/signup_page.dart';
import 'package:komandor_start/pages/splash/splash_page.dart';
import 'package:komandor_start/shared/logging/app_providers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:talker_flutter/talker_flutter.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

const _authRoutes = {'/login', '/signup'};
const _gateRoutes = {'/', '/force-update', '/maintenance'};

final appRouterProvider = Provider<GoRouter>((ref) {
  final talker = ref.watch(talkerProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    observers: [TalkerRouteObserver(talker)],
    refreshListenable: _RouterRefresh(ref),
    redirect: (context, state) {
      final location = state.matchedLocation;
      final gate = ref.read(appGateControllerProvider);
      final session = ref.read(authSessionProvider);
      final onboarding = ref.read(onboardingCompletedProvider);

      return gate.when(
        data: (value) {
          switch (value.status) {
            case AppGateStatus.loading:
              return location == '/' ? null : '/';
            case AppGateStatus.forceUpdate:
              return location == '/force-update' ? null : '/force-update';
            case AppGateStatus.maintenance:
              return location == '/maintenance' ? null : '/maintenance';
            case AppGateStatus.ready:
            case AppGateStatus.error:
              if (session.isLoading || onboarding.isLoading) {
                return location == '/' ? null : '/';
              }

              final tokens = session.asData?.value;
              final authenticated = tokens != null && tokens.hasAccessToken;
              final onboardingDone = onboarding.asData?.value ?? false;

              if (!authenticated) {
                if (_authRoutes.contains(location)) {
                  return null;
                }
                return '/login';
              }

              if (!onboardingDone) {
                if (location == '/onboarding') {
                  return null;
                }
                return '/onboarding';
              }

              if (_authRoutes.contains(location) ||
                  location == '/onboarding' ||
                  _gateRoutes.contains(location)) {
                return '/home';
              }
              return null;
          }
        },
        loading: () => location == '/' ? null : '/',
        error: (_, __) {
          if (session.isLoading || onboarding.isLoading) {
            return location == '/' ? null : '/';
          }
          final tokens = session.asData?.value;
          final authenticated = tokens != null && tokens.hasAccessToken;
          if (!authenticated) {
            return _authRoutes.contains(location) ? null : '/login';
          }
          return location == '/home' ? null : '/home';
        },
      );
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashPage()),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(path: '/signup', builder: (context, state) => const SignUpPage()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomePage()),
      // GoRoute(
      //   path: '/example-list',
      //   builder: (context, state) => const ExampleListPage(),
      // ),
      GoRoute(
        path: '/force-update',
        builder: (context, state) => const ForceUpdatePage(),
      ),
      GoRoute(
        path: '/maintenance',
        builder: (context, state) => const MaintenancePage(),
      ),
    ],
  );
});

class _RouterRefresh extends ChangeNotifier {
  _RouterRefresh(this._ref) {
    _ref
      ..listen(appGateControllerProvider, (_, _) => notifyListeners())
      ..listen(authSessionProvider, (_, _) => notifyListeners())
      ..listen(onboardingCompletedProvider, (_, _) => notifyListeners());
  }

  final Ref _ref;
}
