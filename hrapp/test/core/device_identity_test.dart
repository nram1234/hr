import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/core/device/device_identity.dart';
import 'package:hrapp/core/storage/secure_session_storage.dart';
import 'package:hrapp/core/storage/secure_store.dart';

Future<({String platform, String? model, String? osVersion})> _info() async =>
    (platform: 'android', model: 'samsung SM-A225F', osVersion: '13');

void main() {
  test('device hash is stable for the same install and valid for the backend', () async {
    final store = MemorySecureStore();
    final a = await DeviceIdentityService(store, info: _info).identity();
    final b = await DeviceIdentityService(store, info: _info).identity(); // app restart
    expect(a.hash, b.hash);
    expect(a.hash, matches(RegExp(r'^[0-9a-f]{64}$'))); // devices.device_hash: 16..128 chars
    expect(a.platform, 'android');
    expect(a.model, 'samsung SM-A225F');
    // the raw secret never leaves the device — only its hash
    expect(a.hash, isNot(contains(store.values[DeviceIdentityService.secretKey]!)));
  });

  test('a fresh install (empty keystore) gets a different hash', () async {
    final a = await DeviceIdentityService(MemorySecureStore(), info: _info, random: Random(1)).identity();
    final b = await DeviceIdentityService(MemorySecureStore(), info: _info, random: Random(2)).identity();
    expect(a.hash, isNot(b.hash));
  });

  test('session storage persists, reads and clears via the secure store', () async {
    final store = MemorySecureStore();
    final s = SecureSessionStorage(store);
    expect(await s.hasAccessToken(), isFalse);
    await s.persistSession('{"access_token":"x"}');
    expect(await s.hasAccessToken(), isTrue);
    expect(await s.accessToken(), '{"access_token":"x"}');
    await s.removePersistedSession();
    expect(await s.hasAccessToken(), isFalse);
  });
}
