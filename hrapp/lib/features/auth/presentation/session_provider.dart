import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/models/models.dart';
import '../domain/session.dart';

/// Current session, `null` when signed out. Follows Supabase auth events (sign-in, refresh, sign-out),
/// so role changes from a token refresh reach the router. Overridden in tests.
final sessionProvider = NotifierProvider<SessionController, AppSession?>(SessionController.new);

class SessionController extends Notifier<AppSession?> {
  @override
  AppSession? build() {
    final auth = Supabase.instance.client.auth;
    final sub = auth.onAuthStateChange.listen((e) => state = fromSession(e.session));
    ref.onDispose(sub.cancel);
    return fromSession(auth.currentSession);
  }

  static AppSession? fromSession(Session? s) =>
      s == null ? null : AppSession(userId: s.user.id, claims: JwtClaims.fromAccessToken(s.accessToken));
}
