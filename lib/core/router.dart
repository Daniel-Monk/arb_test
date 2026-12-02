import 'package:arb_test/features/auth/auth_controller.dart';
import 'package:arb_test/features/auth/login_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

const _authRoutes = {'/login', '/register'};

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier(0);
  ref.listen(authControllerProvider, (_, _) => refresh.value++);

  final router = GoRouter(
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authControllerProvider);
      final loc = state.matchedLocation;
      if (!auth.signedIn) {
        return _authRoutes.contains(loc) ? null : '/login';
      }
      if (!auth.verified) {
        return loc == '/verify-email' ? null : '/verify-email';
      }
      if (_authRoutes.contains(loc) || loc == '/verify-email') {
        // go to home page
      }
      return null;
    },
    routes: [GoRoute(path: '/login', builder: (_, _) => const LoginScreen())],
  );

  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});
