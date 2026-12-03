import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/supabase/supabase.dart';
import '../../auth/presentation/session_provider.dart';
import '../../employees/data/profile_repository.dart';

class MonthRow {
  MonthRow(this.employeeId);
  final String employeeId;
  int present = 0, lateDays = 0, lateMinutes = 0, absent = 0, leave = 0, workedMinutes = 0, overtimeMinutes = 0;
}

/// Aggregates attendance_days of a month per employee (HR / executive).
List<MonthRow> summarize(Iterable<AttendanceDay> days) {
  final rows = <String, MonthRow>{};
  for (final d in days) {
    final r = rows.putIfAbsent(d.employeeId, () => MonthRow(d.employeeId));
    switch (d.status) {
      case DayStatus.present || DayStatus.remote || DayStatus.field:
        r.present++;
      case DayStatus.late:
        r.present++;
      case DayStatus.absent:
        r.absent++;
      case DayStatus.leave || DayStatus.halfDay:
        r.leave++;
      default:
        break;
    }
    if (d.lateMinutes > 0) r.lateDays++;
    r.lateMinutes += d.lateMinutes;
    r.workedMinutes += d.workedMinutes;
    r.overtimeMinutes += d.overtimeMinutes;
  }
  return rows.values.toList();
}

final monthlySummaryProvider = FutureProvider.family<List<MonthRow>, DateTime>((ref, month) async {
  ref.watch(sessionProvider);
  final from = DateTime(month.year, month.month);
  final to = DateTime(month.year, month.month + 1).subtract(const Duration(days: 1));
  final db = ref.watch(supabaseProvider);
  final days = <AttendanceDay>[];
  // page through (PostgREST max rows 1000)
  for (var offset = 0;; offset += 1000) {
    final rows = await db.from('attendance_days').select(dayColumns).gte('work_date', Fmt.dateIso(from)).lte('work_date', Fmt.dateIso(to)).order('work_date').range(offset, offset + 999);
    days.addAll(rows.map(AttendanceDay.fromJson));
    if (rows.length < 1000) break;
  }
  return summarize(days);
});

final pendingRegularizationsProvider = FutureProvider<List<Regularization>>((ref) async {
  ref.watch(sessionProvider);
  final rows = await ref.watch(supabaseProvider).from('regularization_requests').select().inFilter('status', ['pending_manager', 'pending_hr']).order('created_at');
  return rows.map(Regularization.fromJson).toList();
});

final pendingExceptionsProvider = FutureProvider<List<AttendanceEvent>>((ref) async {
  ref.watch(sessionProvider);
  final rows = await ref.watch(supabaseProvider).from('attendance_events').select(eventColumns).eq('result', 'pending_exception').order('server_time');
  return rows.map(AttendanceEvent.fromJson).toList();
});

final attendanceDecisionsProvider = Provider<AttendanceDecisions>(AttendanceDecisions.new);

class AttendanceDecisions {
  AttendanceDecisions(this._ref);
  final Ref _ref;

  Future<void> regularization(String id, {required bool approve, String? note}) async {
    await _ref.read(supabaseProvider).rpc<dynamic>('decide_regularization', params: {'p_request': id, 'p_approve': approve, 'p_note': note});
    _ref.invalidate(pendingRegularizationsProvider);
  }

  Future<void> exception(String eventId, {required bool approve, String? note}) async {
    await _ref.read(supabaseProvider).rpc<dynamic>('decide_attendance_exception', params: {'p_event': eventId, 'p_approve': approve, 'p_note': note});
    _ref.invalidate(pendingExceptionsProvider);
  }
}
