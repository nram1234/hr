import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/secure_store.dart';

/// What the backend needs to bind / recognise this phone (`bind_device`, `attendance_check`).
class DeviceIdentity {
  const DeviceIdentity({required this.hash, required this.platform, this.model, this.osVersion});

  /// 64 hex chars — SHA-256 of a random per-install secret kept in the keystore.
  /// Stable across app restarts and updates; a reinstall on Android (or a keystore wipe) yields
  /// a new hash, which the server treats as a new device needing HR approval.
  final String hash;

  /// `ios` | `android`.
  final String platform;
  final String? model;
  final String? osVersion;
}

/// Device model / OS lookup, injectable for tests.
typedef DeviceInfoReader = Future<({String platform, String? model, String? osVersion})> Function();

class DeviceIdentityService {
  DeviceIdentityService(this._store, {DeviceInfoReader? info, Random? random})
    : _info = info ?? readDeviceInfo,
      _random = random ?? Random.secure();

  static const secretKey = 'device_install_secret';
  final SecureStore _store;
  final DeviceInfoReader _info;
  final Random _random;
  DeviceIdentity? _cached;

  Future<DeviceIdentity> identity() async {
    if (_cached != null) return _cached!;
    var secret = await _store.read(secretKey);
    if (secret == null || secret.length < 32) {
      secret = base64Url.encode(List<int>.generate(32, (_) => _random.nextInt(256)));
      await _store.write(secretKey, secret);
    }
    final info = await _info();
    return _cached = DeviceIdentity(
      hash: hashSecret(secret),
      platform: info.platform,
      model: info.model,
      osVersion: info.osVersion,
    );
  }

  static String hashSecret(String secret) => sha256.convert(utf8.encode('hr-device:$secret')).toString();
}

Future<({String platform, String? model, String? osVersion})> readDeviceInfo() async {
  final p = DeviceInfoPlugin();
  if (Platform.isIOS) {
    final i = await p.iosInfo;
    return (platform: 'ios', model: i.utsname.machine, osVersion: i.systemVersion);
  }
  final a = await p.androidInfo;
  return (platform: 'android', model: '${a.manufacturer} ${a.model}'.trim(), osVersion: a.version.release);
}

final deviceIdentityProvider = Provider<DeviceIdentityService>(
  (ref) => DeviceIdentityService(ref.watch(secureStoreProvider)),
);
