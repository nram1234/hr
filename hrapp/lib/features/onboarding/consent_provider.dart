import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/preferences.dart';
import '../../core/device/device_identity.dart';
import '../../core/location/location_permission.dart';
import '../../core/log/log.dart';
import '../auth/presentation/session_provider.dart';
import 'data/consent_repository.dart';

/// Version of the LocationConsent text; bump it to ask everyone again.
const consentTextVersion = 'v1';

enum ConsentState {
  /// Never answered this version → the router shows the consent screen once after sign-in.
  undecided,
  accepted,

  /// "مش دلوقتي" — app usable; check-in explains and asks again.
  deferred,
}

/// The signed-in user's answer for [consentTextVersion], kept per user on the phone
/// (`location_consent:<userId>`) and, once accepted, in `location_consents` on the server.
final consentProvider = NotifierProvider<ConsentController, ConsentState>(ConsentController.new);

class ConsentController extends Notifier<ConsentState> {
  static String keyFor(String userId) => 'location_consent:$userId';
  static String unsyncedKeyFor(String userId) => 'location_consent_unsynced:$userId';

  String? get _userId => ref.read(sessionProvider)?.userId;

  @override
  ConsentState build() {
    final userId = ref.watch(sessionProvider.select((s) => s?.userId));
    if (userId == null) return ConsentState.undecided;
    final prefs = ref.read(sharedPreferencesProvider);
    final local = switch (prefs.getString(keyFor(userId))) {
      '$consentTextVersion:accepted' => ConsentState.accepted,
      '$consentTextVersion:deferred' => ConsentState.deferred,
      _ => ConsentState.undecided,
    };
    if (local == ConsentState.undecided) {
      unawaited(_adoptServerConsent(userId)); // accepted on another phone → don't ask again
    } else if (local == ConsentState.accepted && prefs.getBool(unsyncedKeyFor(userId)) == true) {
      unawaited(_sync(userId));
    }
    return local;
  }

  /// "موافق، اسمح بالموقع": records consent, then (only now) asks the OS for location permission.
  Future<LocationAccess> accept() async {
    final userId = _userId;
    if (userId == null) return LocationAccess.denied;
    await _store(userId, ConsentState.accepted);
    await ref.read(sharedPreferencesProvider).setBool(unsyncedKeyFor(userId), true);
    unawaited(_sync(userId));
    return ref.read(locationPermissionProvider).request();
  }

  /// "مش دلوقتي".
  Future<void> defer() async {
    final userId = _userId;
    if (userId != null) await _store(userId, ConsentState.deferred);
  }

  Future<void> _store(String userId, ConsentState s) async {
    await ref.read(sharedPreferencesProvider).setString(keyFor(userId), '$consentTextVersion:${s.name}');
    state = s;
  }

  Future<void> _sync(String userId) async {
    try {
      final repo = ref.read(consentRepositoryProvider);
      if (repo == null) return;
      final device = await ref.read(deviceIdentityProvider).identity();
      await repo.accept(version: consentTextVersion, platform: device.platform);
      await ref.read(sharedPreferencesProvider).remove(unsyncedKeyFor(userId));
    } on Object catch (e) {
      Log.error('consent sync failed (retried next start): $e'); // stays flagged unsynced
    }
  }

  Future<void> _adoptServerConsent(String userId) async {
    try {
      final repo = ref.read(consentRepositoryProvider);
      if (repo == null) return;
      if (await repo.hasAccepted(consentTextVersion) && _userId == userId && state == ConsentState.undecided) {
        await _store(userId, ConsentState.accepted);
      }
    } on Object catch (e) {
      Log.error('consent lookup failed: $e');
    }
  }
}
