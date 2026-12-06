import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/failures/failure.dart';
import '../../../core/location/location_service.dart';
import '../../../core/models/models.dart';
import '../data/attendance_repository.dart';
import '../domain/check_error.dart';
import '../domain/today.dart';
import 'home/home_providers.dart';

/// What a check-in/out press ended in.
sealed class CheckOutcome {
  const CheckOutcome();
}

/// Accepted, or `pending_exception` (the manager decides later).
final class CheckDone extends CheckOutcome {
  const CheckDone(this.receipt);
  final CheckReceipt receipt;
}

/// Didn't go through. [receipt] is set when the server answered with `rejected`.
final class CheckFailed extends CheckOutcome {
  const CheckFailed(this.error, {this.receipt});
  final CheckError error;
  final CheckReceipt? receipt;
}

/// The last successful receipt (CheckInSuccess, M-20).
class LastReceiptController extends Notifier<CheckReceipt?> {
  @override
  CheckReceipt? build() => null;

  void set(CheckReceipt? value) => state = value;
}

final lastReceiptProvider = NotifierProvider<LastReceiptController, CheckReceipt?>(LastReceiptController.new);

/// The check-in/out press: one location read (D7), compare it to today's sites for display, send it.
/// The server decides; the local comparison only drives the UI.
class CheckFlow {
  CheckFlow(this._ref);

  final Ref _ref;

  /// Reads the location once and records how it compares to today's sites ([lastCheckProvider]).
  Future<Result<LastCheck>> locate(TodayContext today, {String? siteId}) async {
    final r = await _ref.read(locationServiceProvider).readOnce();
    return r.map((fix) {
      final sites = siteId == null ? today.sites : today.sites.where((s) => s.id == siteId).toList();
      final last = LastCheck(
        fix: fix,
        assessment: assess(
          lat: fix.lat,
          lng: fix.lng,
          accuracyM: fix.accuracyM,
          sites: sites,
          mode: today.mode,
          defaults: today.defaults,
        ),
      );
      _ref.read(lastCheckProvider.notifier).set(last);
      return last;
    });
  }

  /// Sends a press with [fix]. Keep [idempotencyKey] when retrying the same press after a network error.
  Future<CheckOutcome> send({
    required String kind,
    required LocationFix fix,
    String? idempotencyKey,
    String? exceptionReason,
    String? siteId,
  }) async {
    final repo = _ref.read(attendanceRepositoryProvider);
    if (repo == null) return const CheckFailed(CheckError.sessionExpired);
    final r = await repo.check(
      CheckRequest(
        kind: kind,
        fix: fix,
        idempotencyKey: idempotencyKey,
        exceptionReason: exceptionReason,
        siteId: siteId,
      ),
    );
    switch (r) {
      case Err(:final failure):
        return CheckFailed(CheckError.fromFailure(failure));
      case Ok(value: final receipt):
        if (receipt.error case final e?) return CheckFailed(e, receipt: receipt);
        _ref.read(lastReceiptProvider.notifier).set(receipt);
        _ref.read(lastCheckProvider.notifier).set(null);
        _ref.invalidate(todayProvider);
        return CheckDone(receipt);
    }
  }

  /// Fresh location read + send — the out-of-zone exception request (and Verify's confirm).
  Future<CheckOutcome> locateAndSend(
    TodayContext today, {
    required String kind,
    String? exceptionReason,
    String? siteId,
  }) async {
    final located = await locate(today, siteId: siteId);
    return switch (located) {
      Err(:final failure) => CheckFailed(CheckError.fromFailure(failure)),
      Ok(value: final last) => send(kind: kind, fix: last.fix, exceptionReason: exceptionReason, siteId: siteId),
    };
  }
}

final checkFlowProvider = Provider<CheckFlow>(CheckFlow.new);
