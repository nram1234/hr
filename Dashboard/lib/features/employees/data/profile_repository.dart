import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/supabase/supabase.dart';
import '../../auth/presentation/session_provider.dart';

const eventColumns =
    'id,tenant_id,employee_id,kind,work_date,server_time,client_time,captured_offline_at,uploaded_late,accuracy_m,distance_m,site_id,method,is_mock,result,reject_reason,exception_reason,decided_by,decided_at,decision_note';
const dayColumns =
    'id,employee_id,work_date,shift_id,status,first_in,last_out,worked_minutes,late_minutes,early_leave_minutes,overtime_minutes,break_minutes,auto_closed,needs_regularization,note';

class LogRow {
  const LogRow({required this.day, this.checkIn});
  final AttendanceDay day;
  final AttendanceEvent? checkIn;
}

class ProfileStats {
  const ProfileStats({this.daysPresent = 0, this.lateDays = 0, this.lateMinutes = 0, this.overtimeMinutes = 0, this.projectMinutes = 0});
  final int daysPresent;
  final int lateDays;
  final int lateMinutes;
  final int overtimeMinutes;
  final int projectMinutes;
}

class ProjectAssignment {
  const ProjectAssignment({required this.projectId, required this.name, this.role, this.joinedOn, this.leftOn, this.status = 'active', this.minutes = 0, this.score});
  final String projectId;
  final String name;
  final String? role;
  final DateTime? joinedOn;
  final DateTime? leftOn;
  final String status;
  final int minutes;
  final double? score;
}

class EvaluationResultRow {
  const EvaluationResultRow({required this.cycleName, required this.periodStart, required this.total, this.band, this.breakdown = const {}, this.note});
  final String? cycleName;
  final DateTime periodStart;
  final double total;
  final String? band;
  final Map<String, dynamic> breakdown;
  final String? note;
}

class EmployeeProfile {
  const EmployeeProfile({
    required this.employee,
    required this.today,
    required this.log,
    required this.stats,
    required this.balances,
    required this.requests,
    required this.projects,
    required this.evaluations,
    this.device,
    this.pendingDevice,
  });

  final Employee employee;
  final AttendanceDay? today;
  final List<LogRow> log;
  final ProfileStats stats;
  final List<LeaveBalance> balances;
  final List<LeaveRequest> requests;
  final List<ProjectAssignment> projects;
  final List<EvaluationResultRow> evaluations;
  final Device? device;
  final Device? pendingDevice;
}

final employeeProfileProvider = FutureProvider.family<EmployeeProfile, String>((ref, id) async {
  ref.watch(sessionProvider);
  final db = ref.watch(supabaseProvider);
  final now = DateTime.now();
  final monthStart = DateTime(now.year, now.month);
  final since = now.subtract(const Duration(days: 45));

  final emp = Employee.fromJson(await db.from('employees').select(employeeColumns).eq('id', id).single());
  final days = (await db.from('attendance_days').select(dayColumns).eq('employee_id', id).gte('work_date', Fmt.dateIso(since)).order('work_date', ascending: false))
      .map(AttendanceDay.fromJson)
      .toList();
  final events = (await db.from('attendance_events').select(eventColumns).eq('employee_id', id).eq('kind', 'in').eq('result', 'accepted').gte('work_date', Fmt.dateIso(since)).order('server_time'))
      .map(AttendanceEvent.fromJson)
      .toList();
  final firstIn = <String, AttendanceEvent>{};
  for (final e in events) {
    firstIn.putIfAbsent(Fmt.dateIso(e.workDate), () => e);
  }
  final balances = (await db.from('leave_balances').select().eq('employee_id', id).eq('year', now.year)).map(LeaveBalance.fromJson).toList();
  final requests = (await db.from('leave_requests').select().eq('employee_id', id).order('start_date', ascending: false).limit(20)).map(LeaveRequest.fromJson).toList();
  final members = await db.from('project_members').select('project_id,role,joined_on,left_on,projects(name,status)').eq('employee_id', id);
  final timesheets = await db.from('timesheet_entries').select('project_id,minutes,work_date').eq('employee_id', id);
  final results = await db.from('evaluation_results').select('final_total,band,breakdown,manager_note,published_at,evaluation_cycles(name,period_start)').eq('employee_id', id).order('created_at', ascending: false);
  final devices = (await db.from('devices').select('id,employee_id,platform,model,os_version,status,requested_at,approved_at,revoked_at').eq('employee_id', id).inFilter('status', ['active', 'pending']))
      .map(Device.fromJson)
      .toList();

  final minutesByProject = <String, int>{};
  var monthProjectMinutes = 0;
  for (final t in timesheets) {
    final pid = t['project_id'] as String;
    final m = (t['minutes'] as num).toInt();
    minutesByProject[pid] = (minutesByProject[pid] ?? 0) + m;
    if (!DateTime.parse(t['work_date'] as String).isBefore(monthStart)) monthProjectMinutes += m;
  }
  final month = days.where((d) => !d.workDate.isBefore(monthStart));
  final todayIso = Fmt.dateIso(now);

  return EmployeeProfile(
    employee: emp,
    today: days.where((d) => Fmt.dateIso(d.workDate) == todayIso).firstOrNull,
    log: [for (final d in days.where((d) => d.firstIn != null || d.status == DayStatus.absent)) LogRow(day: d, checkIn: firstIn[Fmt.dateIso(d.workDate)])],
    stats: ProfileStats(
      daysPresent: month.where((d) => const {DayStatus.present, DayStatus.late, DayStatus.remote, DayStatus.field}.contains(d.status)).length,
      lateDays: month.where((d) => d.lateMinutes > 0).length,
      lateMinutes: month.fold(0, (a, d) => a + d.lateMinutes),
      overtimeMinutes: month.fold(0, (a, d) => a + d.overtimeMinutes),
      projectMinutes: monthProjectMinutes,
    ),
    balances: balances,
    requests: requests,
    projects: [
      for (final m in members)
        ProjectAssignment(
          projectId: m['project_id'] as String,
          name: ((m['projects'] as Map?)?['name'] as String?) ?? '',
          status: ((m['projects'] as Map?)?['status'] as String?) ?? 'active',
          role: m['role'] as String?,
          joinedOn: m['joined_on'] == null ? null : DateTime.parse(m['joined_on'] as String),
          leftOn: m['left_on'] == null ? null : DateTime.parse(m['left_on'] as String),
          minutes: minutesByProject[m['project_id']] ?? 0,
        ),
    ],
    evaluations: [
      for (final r in results)
        EvaluationResultRow(
          cycleName: (r['evaluation_cycles'] as Map?)?['name'] as String?,
          periodStart: DateTime.parse(((r['evaluation_cycles'] as Map?)?['period_start'] as String?) ?? Fmt.dateIso(now)),
          total: (r['final_total'] as num).toDouble(),
          band: r['band'] as String?,
          breakdown: (r['breakdown'] as Map?)?.cast<String, dynamic>() ?? const {},
          note: r['manager_note'] as String?,
        ),
    ],
    device: devices.where((d) => d.status == DeviceStatus.active).firstOrNull,
    pendingDevice: devices.where((d) => d.status == DeviceStatus.pending).firstOrNull,
  );
});

final employeeAuditProvider = FutureProvider.family<List<AuditEntry>, String>((ref, id) async {
  ref.watch(sessionProvider);
  final rows = await ref.watch(supabaseProvider).from('audit_log').select().eq('entity_id', id).order('at', ascending: false).limit(100);
  return rows.map(AuditEntry.fromJson).toList();
});
