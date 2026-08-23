import 'package:bank/enum/auth_status.dart';
import 'package:bank/main.dart';
import 'package:bank/service/auth_service.dart';
import 'package:bank/ui/auth/login_ui.dart';
import 'package:bank/ui/auth/register_ui.dart';
import 'package:bank/ui/bottom_navigation.dart';
import 'package:bank/ui/dashboard.dart';
import 'package:go_router/go_router.dart';
import 'package:bank/ui/splash_ui.dart';

final router = GoRouter(
  refreshListenable: getIt<AuthService>().authState,
  redirect: ((context, state) {
    final loggedIn =
        getIt<AuthService>().authState.value == AuthStatus.authenticated;

    final isLogin = state.matchedLocation == '/login';

    if (!loggedIn && !isLogin) {
      return '/login';
    }

    if (loggedIn && isLogin) {
      return '/bottom-navigation';
    }

    return null;
  }),
  routes: [
    GoRoute(
      path: "/splash",
      name: 'splash',
      builder: (context, state) => SplashUi(),
    ),
    GoRoute(
      path: "/login",
      name: 'login',
      builder: (context, state) => LoginUi(),
    ),
    GoRoute(
      path: "/signup",
      name: 'signup',
      builder: (context, state) => RegisterUi(),
    ),
    GoRoute(
      path: '/dashboard',
      name: 'dashboard',
      builder: (context, state) => Dashboard(),
    ),
    GoRoute(
      path: "/bottom-navigation",
      name: "bottom_navigation",
      builder: (context, state) => BottomNavigation(),
    ),
  ],
  initialLocation: '/splash',
);
