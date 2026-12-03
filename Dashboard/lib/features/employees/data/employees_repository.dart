import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/supabase/supabase.dart';
import '../../auth/presentation/session_provider.dart';

/// Employees list query — mirrors the URL (?q=&type=&dept=&branch=&device=&page=&size=&sort=&asc=).
class EmployeeQuery {
  const EmployeeQuery({this.q = '', this.type, this.departmentId, this.branchId, this.devicePending = false, this.page = 0, this.size = 25, this.sort = 'full_name_ar', this.ascending = true});

  final String q;
  final WorkType? type;
  final String? departmentId;
  final String? branchId;
  final bool devicePending;
  final int page;
  final int size;
  final String sort;
  final bool ascending;

  factory EmployeeQuery.fromUri(Map<String, String> p) => EmployeeQuery(
        q: p['q'] ?? '',
        type: WorkType.values.where((t) => t.name == p['type']).firstOrNull,
        departmentId: p['dept'],
        branchId: p['branch'],
        devicePending: p['device'] == 'pending',
        page: int.tryParse(p['page'] ?? '') ?? 0,
        size: const [25, 50, 100].contains(int.tryParse(p['size'] ?? '')) ? int.parse(p['size']!) : 25,
        sort: const ['full_name_ar', 'employee_no', 'hired_at', 'work_type'].contains(p['sort']) ? p['sort']! : 'full_name_ar',
        ascending: p['asc'] != '0',
      );

  Map<String, String> toUri() => {
        if (q.isNotEmpty) 'q': q,
        if (type != null) 'type': type!.name,
        'dept': ?departmentId,
        'branch': ?branchId,
        if (devicePending) 'device': 'pending',
        if (page > 0) 'page': '$page',
        if (size != 25) 'size': '$size',
        if (sort != 'full_name_ar') 'sort': sort,
        if (!ascending) 'asc': '0',
      };

  EmployeeQuery copyWith({String? q, WorkType? Function()? type, String? Function()? departmentId, String? Function()? branchId, bool? devicePending, int? page, int? size, String? sort, bool? ascending}) =>
      EmployeeQuery(
        q: q ?? this.q,
        type: type != null ? type() : this.type,
        departmentId: departmentId != null ? departmentId() : this.departmentId,
        branchId: branchId != null ? branchId() : this.branchId,
        devicePending: devicePending ?? this.devicePending,
        page: page ?? this.page,
        size: size ?? this.size,
        sort: sort ?? this.sort,
        ascending: ascending ?? this.ascending,
      );

  @override
  bool operator ==(Object other) => other is EmployeeQuery && other.toUri().toString() == toUri().toString();
  @override
  int get hashCode => toUri().toString().hashCode;
}

class EmployeeRow {
  const EmployeeRow({required this.employee, required this.today, this.device, this.pendingDevice = false, this.mockToday = false});
  final Employee employee;
  final DayStatus today;
  final Device? device;
  final bool pendingDevice;
  final bool mockToday;
}

class EmployeePage {
  const EmployeePage({required this.rows, required this.total});
  final List<EmployeeRow> rows;
  final int total;
}

/// Strips characters that would break a PostgREST `or=` filter.
String sanitizeSearch(String q) => q.replaceAll(RegExp(r'[,()*%\\]'), ' ').trim();

final employeesRepositoryProvider = Provider<EmployeesRepository>((ref) => EmployeesRepository(ref.watch(supabaseProvider)));

class EmployeesRepository {
  EmployeesRepository(this._db);
  final SupabaseClient _db;
  SupabaseClient get client => _db;

  Future<EmployeePage> list(EmployeeQuery query, {DateTime? today}) async {
    final day = Fmt.dateIso(today ?? DateTime.now());
    List<String>? pendingIds;
    if (query.devicePending) {
      final pend = await _db.from('devices').select('employee_id').eq('status', 'pending');
      pendingIds = [for (final r in pend) r['employee_id'] as String];
      if (pendingIds.isEmpty) return const EmployeePage(rows: [], total: 0);
    }
    var q = _db.from('employees').select(employeeColumns);
    final s = sanitizeSearch(query.q);
    if (s.isNotEmpty) {
      q = q.or('full_name_ar.ilike.*$s*,full_name_en.ilike.*$s*,email.ilike.*$s*,employee_no.ilike.*$s*');
    }
    if (query.type != null) q = q.eq('work_type', query.type!.name);
    if (query.departmentId != null) q = q.eq('department_id', query.departmentId!);
    if (query.branchId != null) q = q.eq('branch_id', query.branchId!);
    if (pendingIds != null) q = q.inFilter('id', pendingIds);
    q = q.neq('status', 'terminated');
    final from = query.page * query.size;
    final res = await q.order(query.sort, ascending: query.ascending).range(from, from + query.size - 1).count(CountOption.exact);
    final employees = res.data.map(Employee.fromJson).toList();
    if (employees.isEmpty) return EmployeePage(rows: const [], total: res.count);

    final ids = [for (final e in employees) e.id];
    final days = await _db.from('attendance_days').select('employee_id,status').eq('work_date', day).inFilter('employee_id', ids);
    final devices = await _db.from('devices').select('id,employee_id,platform,model,os_version,status,requested_at,approved_at,revoked_at').inFilter('employee_id', ids).inFilter('status', ['active', 'pending']);
    final mocks = await _db.from('attendance_events').select('employee_id').eq('work_date', day).eq('reject_reason', 'mock_location').inFilter('employee_id', ids);

    final status = {for (final d in days) d['employee_id'] as String: DayStatus.values.byName(_camel(d['status'] as String))};
    final active = <String, Device>{};
    final pending = <String>{};
    for (final d in devices.map(Device.fromJson)) {
      if (d.status == DeviceStatus.active) active[d.employeeId] = d;
      if (d.status == DeviceStatus.pending) pending.add(d.employeeId);
    }
    final mockSet = {for (final m in mocks) m['employee_id'] as String};
    return EmployeePage(
      total: res.count,
      rows: [
        for (final e in employees)
          EmployeeRow(
            employee: e,
            today: switch (status[e.id]) { null || DayStatus.pending => DayStatus.notYet, final s => s },
            device: active[e.id],
            pendingDevice: pending.contains(e.id),
            mockToday: mockSet.contains(e.id),
          ),
      ],
    );
  }

  static String _camel(String snake) {
    final parts = snake.split('_');
    return parts.first + parts.skip(1).map((p) => p[0].toUpperCase() + p.substring(1)).join();
  }
}

/// Invites can't be sent yet (Edge Function not deployed — TASKS S-04).
class InviteUnavailable implements Exception {
  const InviteUnavailable();
}

class InviteResult {
  const InviteResult({required this.invited, required this.skipped});
  final int invited;
  final List<String> skipped;
}

extension EmployeeWrites on EmployeesRepository {
  static const _writable = [
    'employee_no', 'full_name_ar', 'full_name_en', 'email', 'phone', 'job_title', 'department_id', 'branch_id',
    'manager_id', 'work_type', 'hybrid_schedule', 'hired_at', 'status', 'shift_id',
  ];

  Map<String, dynamic> _payload(Employee e) {
    final json = e.toJson();
    return {
      for (final k in _writable) k: json[k],
      if (e.hiredAt != null) 'hired_at': Fmt.dateIso(e.hiredAt!),
    };
  }

  /// Creates or updates an employee and syncs the allowed sites. Returns the employee id.
  Future<String> save(Employee e, {required bool isNew, List<String> siteIds = const []}) async {
    final db = client;
    String id;
    if (isNew) {
      final row = await db.from('employees').insert({..._payload(e), 'tenant_id': e.tenantId, 'status': 'invited'}).select('id').single();
      id = row['id'] as String;
    } else {
      await db.from('employees').update(_payload(e)).eq('id', e.id);
      id = e.id;
    }
    await db.from('employee_sites').delete().eq('employee_id', id);
    if (siteIds.isNotEmpty) {
      await db.from('employee_sites').insert([for (final s in siteIds) {'tenant_id': e.tenantId, 'employee_id': id, 'site_id': s}]);
    }
    return id;
  }

  Future<List<String>> siteIdsOf(String employeeId) async {
    final rows = await client.from('employee_sites').select('site_id').eq('employee_id', employeeId);
    return [for (final r in rows) r['site_id'] as String];
  }

  Future<Employee> get(String id) async =>
      Employee.fromJson(await client.from('employees').select(employeeColumns).eq('id', id).single());

  /// Employees waiting for an invite (no linked user yet).
  Future<List<Employee>> invitable() async {
    final rows = await client.from('employees').select(employeeColumns).isFilter('user_id', null).eq('status', 'invited').order('full_name_ar');
    return rows.map(Employee.fromJson).toList();
  }

  Future<InviteResult> invite(List<String> ids, {String? redirectTo}) async {
    try {
      final res = await client.functions.invoke('invite-employees', body: {'employee_ids': ids, 'redirect_to': ?redirectTo});
      final data = (res.data as Map).cast<String, dynamic>();
      return InviteResult(
        invited: (data['invited'] as List).length,
        skipped: [for (final s in data['skipped'] as List) ((s as Map)['reason'] ?? '').toString()],
      );
    } on FunctionException catch (e) {
      if (e.status == 404) throw const InviteUnavailable();
      rethrow;
    }
  }
}

final employeePageProvider = FutureProvider.family<EmployeePage, EmployeeQuery>((ref, query) {
  ref.watch(sessionProvider);
  return ref.watch(employeesRepositoryProvider).list(query);
});
