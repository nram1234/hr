import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/preferences.dart';

/// Version of the LocationConsent text; bump it to ask everyone again.
const consentTextVersion = 'v1';

enum ConsentState {
  /// Never answered this version → the router shows the consent screen once after sign-in.
  undecided,
  accepted,

  /// "مش دلوقتي" — app usable; check-in asks again.
  deferred,
}

/// Local record of the user's answer for [consentTextVersion]. M-12 also stores acceptance
/// server-side in `location_consents`.
final consentProvider = NotifierProvider<ConsentController, ConsentState>(ConsentController.new);

class ConsentController extends Notifier<ConsentState> {
  static const key = 'location_consent';

  @override
  ConsentState build() => switch (ref.read(sharedPreferencesProvider).getString(key)) {
    '$consentTextVersion:accepted' => ConsentState.accepted,
    '$consentTextVersion:deferred' => ConsentState.deferred,
    _ => ConsentState.undecided,
  };

  Future<void> set(ConsentState s) async {
    state = s;
    final prefs = ref.read(sharedPreferencesProvider);
    if (s == ConsentState.undecided) {
      await prefs.remove(key);
    } else {
      await prefs.setString(key, '$consentTextVersion:${s.name}');
    }
  }
}
