import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/supabase/supabase.dart';
import '../../auth/presentation/session_provider.dart';

class LeaveQueue {
  const LeaveQueue({required this.requests, required this.balances, required this.calendar, required this.onLeaveToday});
  final List<LeaveRequest> requests; // pending (manager / HR)
  final Map<(String, String), LeaveBalance> balances; // (employee, type) → balance of the request's year
  final List<LeaveCalendarEntry> calendar; // live requests overlapping the queue window
  final int onLeaveToday;
}

/// Same-department overlaps for a request (excluding itself).
List<LeaveCalendarEntry> conflictsFor(LeaveRequest r, String? departmentId, List<LeaveCalendarEntry> calendar) => [
      for (final c in calendar)
        if (c.id != r.id && c.employeeId != r.employeeId && departmentId != null && c.departmentId == departmentId &&
            !c.endDate.isBefore(r.startDate) && !c.startDate.isAfter(r.endDate))
          c,
    ];

final leaveQueueProvider = FutureProvider<LeaveQueue>((ref) async {
  ref.watch(sessionProvider);
  final db = ref.watch(supabaseProvider);
  final requests = (await db.from('leave_requests').select().inFilter('status', ['pending_manager', 'pending_hr']).order('created_at'))
      .map(LeaveRequest.fromJson)
      .toList();
  final today = DateTime.now();
  final from = [today, ...requests.map((r) => r.startDate)].reduce((a, b) => a.isBefore(b) ? a : b);
  final to = [today, ...requests.map((r) => r.endDate)].reduce((a, b) => a.isAfter(b) ? a : b);
  final calendar = (await db.from('leave_calendar').select().lte('start_date', Fmt.dateIso(to)).gte('end_date', Fmt.dateIso(from)))
      .map(LeaveCalendarEntry.fromJson)
      .toList();
  final ids = {for (final r in requests) r.employeeId}.toList();
  final balances = ids.isEmpty
      ? const <LeaveBalance>[]
      : (await db.from('leave_balances').select().inFilter('employee_id', ids)).map(LeaveBalance.fromJson).toList();
  final todayIso = Fmt.dateIso(today);
  return LeaveQueue(
    requests: requests,
    balances: {for (final b in balances) (b.employeeId, '${b.leaveTypeId}:${b.year}'): b},
    calendar: calendar,
    onLeaveToday: calendar
        .where((c) => c.status == RequestStatus.approved && Fmt.dateIso(c.startDate).compareTo(todayIso) <= 0 && Fmt.dateIso(c.endDate).compareTo(todayIso) >= 0)
        .map((c) => c.employeeId)
        .toSet()
        .length,
  );
});

extension LeaveQueueX on LeaveQueue {
  LeaveBalance? balanceFor(LeaveRequest r) => balances[(r.employeeId, '${r.leaveTypeId}:${r.startDate.year}')];
}

final leaveActionsProvider = Provider<LeaveActions>(LeaveActions.new);

class LeaveActions {
  LeaveActions(this._ref);
  final Ref _ref;

  Future<BulkDecision> bulk(List<String> ids, {required bool approve, String? note}) async {
    final res = await _ref.read(supabaseProvider).rpc<dynamic>('hr_bulk_decide_leaves', params: {'p_requests': ids, 'p_approve': approve, 'p_note': note});
    _ref.invalidate(leaveQueueProvider);
    return BulkDecision.fromJson((res as Map).cast<String, dynamic>());
  }

  Future<void> decide(String id, {required bool approve, String? note}) async {
    await _ref.read(supabaseProvider).rpc<dynamic>('decide_leave_request', params: {'p_request': id, 'p_approve': approve, 'p_note': note});
    _ref.invalidate(leaveQueueProvider);
  }
}
