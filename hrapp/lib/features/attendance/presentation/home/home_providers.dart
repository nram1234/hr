import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/failures/failure.dart';
import '../../../../core/location/location_service.dart';
import '../../data/attendance_repository.dart';
import '../../domain/today.dart';

/// Phone clock, overridable in tests. Add `TodayContext.serverOffset` for display.
final clockProvider = Provider<DateTime Function()>((_) => DateTime.now);

/// Today's context for Home (shift, mode, sites, events). Errors surface as [Failure].
/// No automatic retry: the error view has a Retry button and pull-to-refresh.
final todayProvider = FutureProvider.autoDispose<TodayContext>(retry: (_, _) => null, (ref) async {
  final repo = ref.watch(attendanceRepositoryProvider);
  if (repo == null) throw const AuthFailure('signed_out');
  final r = await repo.today();
  if (r case Err(:final failure)) throw failure;
  return r.valueOrNull!;
});

/// The one location read of the last check-in/out press (set by Verify, M-19) and how it compared to the
/// sites. Home never reads location itself (D7: location only on the check-in/out press).
class LastCheck {
  const LastCheck({required this.fix, required this.assessment});

  final LocationFix fix;
  final Assessment assessment;
}

class LastCheckController extends Notifier<LastCheck?> {
  @override
  LastCheck? build() => null;

  void set(LastCheck? value) => state = value;
}

final lastCheckProvider = NotifierProvider<LastCheckController, LastCheck?>(LastCheckController.new);
