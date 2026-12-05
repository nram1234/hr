import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/core/failures/failure.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('guard wraps values and errors', () async {
    final ok = await Result.guard(() async => 42);
    expect(ok.valueOrNull, 42);
    expect(ok.map((v) => v + 1).valueOrNull, 43);

    final err = await Result.guard<int>(() async => throw const SocketException('down'));
    expect(err.isOk, isFalse);
    expect(err.failureOrNull, isA<NetworkFailure>());
    expect(err.map((v) => v + 1).failureOrNull, isA<NetworkFailure>());
    expect(err.when(ok: (_) => 'ok', err: (f) => f.code), 'network');
  });

  test('server error codes are mapped', () {
    expect(toFailure(TimeoutException('t')), isA<NetworkFailure>());
    expect(toFailure(http.ClientException('Failed host lookup')), isA<NetworkFailure>());
    expect(toFailure(AuthRetryableFetchException(message: 'offline')), isA<NetworkFailure>());
    expect(toFailure(const PostgrestException(message: 'device_not_bound', code: 'P0001')).code, 'device_not_bound');
    expect(toFailure(const PostgrestException(message: 'denied', code: '42501')).code, 'forbidden');
    expect(toFailure(const PostgrestException(message: 'Some sentence.', code: 'P0001')).code, 'P0001');
    expect(toFailure(const AuthException('bad', code: 'invalid_credentials')), isA<AuthFailure>());
    expect(toFailure(const FunctionException(status: 422, details: {'error': 'gps_too_weak'})).code, 'gps_too_weak');
    expect(toFailure(const FunctionException(status: 500)).code, 'http_500');
    expect(toFailure(StateError('x')), isA<UnknownFailure>());
  });
}
