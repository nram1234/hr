import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/l10n/l10n.dart';
import '../features/auth/domain/session.dart';
import '../features/auth/presentation/login_page.dart';
import '../features/auth/presentation/session_provider.dart';
import '../features/common/coming_soon_page.dart';
import '../features/common/no_access_page.dart';
import 'pages.dart';
import 'routes.dart';
import 'shell/app_shell.dart';

/// Pure redirect rule (unit-tested): where should [location] go for [session]?
String? redirectFor(AppSession? session, String location, {bool passwordSetup = false}) {
  final public = Routes.public.contains(location);
  if (session == null) {
    return public ? null : '${Routes.login}${location == '/' ? '' : '?from=${Uri.encodeComponent(location)}'}';
  }
  if (passwordSetup && location != Routes.setPassword) return Routes.setPassword;
  final isSa = session.platformAdmin && session.tenantId == null;
  if (isSa) {
    if (public || !location.startsWith('/sa')) return location == Routes.setPassword ? null : Routes.saTenants;
    return null;
  }
  if (!session.canUseDashboard) return location == Routes.noAccess ? null : Routes.noAccess;
  if (location.startsWith('/sa') || location == Routes.noAccess || (public && location != Routes.setPassword)) {
    return Routes.overview;
  }
  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(sessionProvider, (_, _) => refresh.value++);
  ref.listen(passwordSetupProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  Widget shell(GoRouterState s, Widget child, {bool sa = false}) =>
      AppShell(location: s.uri.path, superAdmin: sa, child: child);

  return GoRouter(
    initialLocation: Routes.overview,
    refreshListenable: refresh,
    redirect: (context, state) => redirectFor(
      ref.read(sessionProvider),
      state.uri.path,
      passwordSetup: ref.read(passwordSetupProvider),
    ),
    routes: [
      GoRoute(path: Routes.login, builder: (_, s) => LoginPage(from: s.uri.queryParameters['from'])),
      GoRoute(path: Routes.saLogin, builder: (_, _) => const LoginPage(superAdmin: true)),
      GoRoute(path: Routes.forgotPassword, builder: (_, _) => const ForgotPasswordPage()),
      GoRoute(path: Routes.setPassword, builder: (_, _) => const SetPasswordPage()),
      GoRoute(path: Routes.noAccess, builder: (_, _) => const NoAccessPage()),
      ShellRoute(
        builder: (_, s, child) => shell(s, child),
        routes: [
          GoRoute(path: Routes.overview, builder: (_, s) => Pages.overview(s)),
          GoRoute(
            path: Routes.employees,
            builder: (_, s) => Pages.employees(s),
            routes: [GoRoute(path: ':id', builder: (_, s) => Pages.employeeProfile(s))],
          ),
          GoRoute(path: Routes.attendance, builder: (_, s) => Pages.attendance(s)),
          GoRoute(path: Routes.leaves, builder: (_, s) => Pages.leaves(s)),
          GoRoute(path: Routes.reports, builder: (_, s) => Pages.reports(s)),
          GoRoute(path: Routes.settings, builder: (_, s) => Pages.settings(s)),
          GoRoute(path: Routes.projects, builder: (c, _) => ComingSoonPage(title: c.l10n.navProjects)),
          GoRoute(path: Routes.evaluations, builder: (c, _) => ComingSoonPage(title: c.l10n.navEvaluations)),
        ],
      ),
      ShellRoute(
        builder: (_, s, child) => shell(s, child, sa: true),
        routes: [
          GoRoute(
            path: Routes.saTenants,
            builder: (_, s) => Pages.saTenants(s),
            routes: [GoRoute(path: ':id', builder: (_, s) => Pages.saTenant(s))],
          ),
          GoRoute(path: Routes.saPlans, builder: (c, _) => ComingSoonPage(title: c.l10n.navPlans)),
          GoRoute(path: Routes.saUsage, builder: (c, _) => ComingSoonPage(title: c.l10n.navUsage)),
          GoRoute(path: Routes.saSupport, builder: (c, _) => ComingSoonPage(title: c.l10n.navSupport)),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(body: Center(child: Text(context.l10n.commonEmpty))),
    debugLogDiagnostics: kDebugMode,
  );
});
