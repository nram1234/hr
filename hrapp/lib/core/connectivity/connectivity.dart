import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final connectivityProvider = Provider<Connectivity>((ref) => Connectivity());

/// `true` while the device has any network interface up. This is a hint for the
/// offline banner / queue — a request can still fail, so callers still handle [NetworkFailure].
final isOnlineProvider = StreamProvider<bool>((ref) async* {
  final c = ref.watch(connectivityProvider);
  yield isOnline(await c.checkConnectivity());
  yield* c.onConnectivityChanged.map(isOnline).distinct();
});

bool isOnline(List<ConnectivityResult> r) => r.any((x) => x != ConnectivityResult.none);
