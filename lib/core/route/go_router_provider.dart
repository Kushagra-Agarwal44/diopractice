import 'package:diopractice/core/route/route_name.dart';
import 'package:diopractice/features/login/presentation/ui/login_screen.dart';
import 'package:diopractice/features/signup/presentation/ui/signUp_Screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: loginRoute,
    routes: [
      GoRoute(
        path: loginRoute,
        // name: loginRoute,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: signupRoute,
        // name: signupRoute,
        builder: (context, state) => const SignupScreen(),
      ),
    ],
  );
});