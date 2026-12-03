import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/auth_repository.dart';
import '../domain/session.dart';

/// Current session (null = signed out). Every data provider watches this, so signing out clears all caches.
final sessionProvider = NotifierProvider<SessionController, AppSession?>(SessionController.new);

/// True while the user arrived from an invite / password-recovery link and must choose a password.
final passwordSetupProvider = NotifierProvider<PasswordSetup, bool>(PasswordSetup.new);

class PasswordSetup extends Notifier<bool> {
  @override
  bool build() => false;
  void set(bool v) => state = v;
}

class SessionController extends Notifier<AppSession?> {
  StreamSubscription<AuthState>? _sub;

  @override
  AppSession? build() {
    final repo = ref.watch(authRepositoryProvider);
    _sub = repo.changes.listen((event) {
      if (event.event == AuthChangeEvent.passwordRecovery) {
        ref.read(passwordSetupProvider.notifier).set(true);
      }
      state = repo.current;
    });
    ref.onDispose(() => _sub?.cancel());
    // Invite / recovery links land with #…type=invite|recovery → the user must choose a password first.
    final fragment = Uri.base.fragment;
    if (fragment.contains('type=invite') || fragment.contains('type=recovery')) {
      Future.microtask(() => ref.read(passwordSetupProvider.notifier).set(true));
    }
    return repo.current;
  }

  /// Used by tests and after sign-in.
  void set(AppSession? session) => state = session;
}
