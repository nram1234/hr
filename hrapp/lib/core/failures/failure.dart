import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

/// What went wrong, in terms the UI can turn into a message.
/// [code] is the stable server/app error code (e.g. `device_not_bound`, `gps_too_weak`).
sealed class Failure {
  const Failure(this.code, [this.detail]);

  final String code;

  /// Developer detail for logs — never shown to users.
  final String? detail;

  @override
  String toString() => '$runtimeType($code${detail == null ? '' : ': $detail'})';
}

/// No connection / request timed out — retry or queue offline.
final class NetworkFailure extends Failure {
  const NetworkFailure([String? detail]) : super('network', detail);
}

/// Not signed in, session expired or wrong credentials.
final class AuthFailure extends Failure {
  const AuthFailure(super.code, [super.detail]);
}

/// The server refused the action with a known code (RLS, validation, business rule).
final class ServerFailure extends Failure {
  const ServerFailure(super.code, [super.detail]);
}

/// A problem on the phone itself (location permission / GPS off / no fix) — no server involved.
final class DeviceFailure extends Failure {
  const DeviceFailure(super.code, [super.detail]);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([String? detail]) : super('unknown', detail);
}

/// Maps any thrown object to a [Failure].
Failure toFailure(Object error) => switch (error) {
  Failure() => error,
  SocketException() ||
  TimeoutException() ||
  HttpException() ||
  http.ClientException() => NetworkFailure(error.toString()),
  // gotrue wraps "can't reach the server" in a retryable auth error
  AuthRetryableFetchException() => NetworkFailure(error.message),
  AuthException(:final code, :final message) => AuthFailure(code ?? 'auth', message),
  PostgrestException(:final code, :final message) => ServerFailure(_postgrestCode(code, message), message),
  FunctionException(:final details, :final status) => ServerFailure(
    _functionCode(details) ?? 'http_$status',
    details?.toString(),
  ),
  _ => UnknownFailure(error.toString()),
};

/// Our SQL raises `raise exception 'device_not_bound'` (P0001) or with `errcode = '22023'`
/// (`too_many_attempts`, leave validation) — the message is the code.
String _postgrestCode(String? code, String message) {
  if ((code == 'P0001' || code == '22023') && RegExp(r'^[a-z][a-z0-9_]*$').hasMatch(message)) return message;
  if (code == '42501') return 'forbidden';
  return code ?? 'server';
}

String? _functionCode(Object? details) => switch (details) {
  {'error': final String e} => e,
  {'code': final String c} => c,
  _ => null,
};

/// Success or a [Failure]. Repositories return this instead of throwing.
sealed class Result<T> {
  const Result();

  /// Runs [body] and captures any error as a [Failure].
  static Future<Result<T>> guard<T>(Future<T> Function() body) async {
    try {
      return Ok(await body());
    } on Object catch (e) {
      return Err(toFailure(e));
    }
  }

  bool get isOk => this is Ok<T>;
  T? get valueOrNull => switch (this) {
    Ok(:final value) => value,
    Err() => null,
  };
  Failure? get failureOrNull => switch (this) {
    Ok() => null,
    Err(:final failure) => failure,
  };

  R when<R>({required R Function(T value) ok, required R Function(Failure failure) err}) => switch (this) {
    Ok(:final value) => ok(value),
    Err(:final failure) => err(failure),
  };

  Result<R> map<R>(R Function(T value) f) => switch (this) {
    Ok(:final value) => Ok(f(value)),
    Err(:final failure) => Err(failure),
  };
}

final class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

final class Err<T> extends Result<T> {
  const Err(this.failure);
  final Failure failure;
}
