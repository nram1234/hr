import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/l10n/l10n.dart';
import '../features/attendance/presentation/home/home_page.dart';
import '../features/auth/domain/session.dart';
import '../features/auth/presentation/login_page.dart';
import '../features/auth/presentation/session_provider.dart';
import '../features/common/simple_pages.dart';
import '../features/onboarding/consent_provider.dart';
import '../features/onboarding/location_consent_page.dart';
import 'routes.dart';
import 'shell/app_shell.dart';

/// Pure redirect rule (unit-tested): where should [location] go?
/// 1. signed out → /login (public routes only)  2. no tenant claims → /no-access
/// 3. consent never answered → /onboarding/location  4. manager-only routes need a manager role.
String? redirectFor(AppSession? session, ConsentState consent, String location) {
  final public = Routes.public.contains(location);
  if (session == null) return public ? null : Routes.login;
  if (!session.hasTenant) return location == Routes.noAccess ? null : Routes.noAccess;
  if (consent == ConsentState.undecided) return location == Routes.consent ? null : Routes.consent;
  if (public || location == Routes.noAccess || location == Routes.consent) return Routes.home;
  if (Routes.isManagerOnly(location) && !session.isManager) return Routes.home;
  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(sessionProvider, (_, _) => refresh.value++);
  ref.listen(consentProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  Widget soon(String title, {bool back = false}) => ComingSoonPage(title: title, showBack: back);

  return GoRouter(
    initialLocation: Routes.home,
    refreshListenable: refresh,
    redirect: (context, state) => redirectFor(ref.read(sessionProvider), ref.read(consentProvider), state.uri.path),
    routes: [
      GoRoute(path: Routes.login, builder: (_, _) => const LoginPage()),
      GoRoute(path: Routes.consent, builder: (_, _) => const LocationConsentPage()),
      GoRoute(
        path: Routes.noAccess,
        builder: (_, _) => NoAccessPage(onSignOut: () => Supabase.instance.client.auth.signOut()),
      ),
      ShellRoute(
        builder: (_, s, child) => AppShell(location: s.uri.path, child: child),
        routes: [
          GoRoute(path: Routes.home, builder: (_, _) => const HomePage()),
          GoRoute(path: Routes.attendance, builder: (c, _) => soon(c.l10n.tabAttendance)), // M-22
          GoRoute(path: Routes.leaves, builder: (c, _) => soon(c.l10n.tabLeaves)), // M-25
          GoRoute(path: Routes.team, builder: (c, _) => soon(c.l10n.teamTodayTitle)), // M-32
          GoRoute(path: Routes.profile, builder: (c, _) => soon(c.l10n.tabProfile)), // M-29
        ],
      ),
      GoRoute(path: Routes.verify, builder: (c, _) => soon(c.l10n.homeCheckInNow, back: true)), // M-19
      GoRoute(path: Routes.notifications, builder: (c, _) => soon(c.l10n.notificationsTitle, back: true)), // M-27
      GoRoute(path: Routes.approvals, builder: (c, _) => soon(c.l10n.approvalsTitle, back: true)), // M-31
    ],
    errorBuilder: (context, state) => soon(context.l10n.commonEmpty, back: true),
    debugLogDiagnostics: kDebugMode,
  );
});
