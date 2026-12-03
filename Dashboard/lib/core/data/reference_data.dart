import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/session_provider.dart';
import '../models/models.dart';
import '../supabase/supabase.dart';

/// Tenant reference data shared by every page. Each provider watches the session → cleared on sign-out.
/// Column lists are explicit (BACKEND_API §1: never `select=*` on sites).

const siteColumns =
    'id,tenant_id,branch_id,name_ar,name_en,kind,radius_m,address,client_name,project_id,allowed_methods,out_of_zone_policy,accuracy_limit_m,wifi_bssids,active,lat,lng';
const employeeColumns =
    'id,tenant_id,user_id,employee_no,full_name_ar,full_name_en,email,phone,job_title,department_id,branch_id,manager_id,work_type,hybrid_schedule,shift_id,hired_at,status,avatar_path';

Future<List<T>> _list<T>(Ref ref, String table, String columns, T Function(Map<String, dynamic>) parse, {String? order}) async {
  ref.watch(sessionProvider);
  final q = ref.watch(supabaseProvider).from(table).select(columns);
  final rows = await (order == null ? q : q.order(order));
  return rows.map(parse).toList();
}

final branchesProvider = FutureProvider<List<Branch>>((ref) => _list(ref, 'branches', 'id,tenant_id,name_ar,name_en,address,active', Branch.fromJson, order: 'name_ar'));
final departmentsProvider = FutureProvider<List<Department>>((ref) => _list(ref, 'departments', 'id,tenant_id,name_ar,name_en,min_presence,active', Department.fromJson, order: 'name_ar'));
final shiftsProvider = FutureProvider<List<Shift>>((ref) => _list(ref, 'shifts', '*', Shift.fromJson, order: 'name_ar'));
final sitesProvider = FutureProvider<List<Site>>((ref) => _list(ref, 'site_list', siteColumns, Site.fromJson, order: 'name_ar'));
final leaveTypesProvider = FutureProvider<List<LeaveType>>((ref) => _list(ref, 'leave_types', '*', LeaveType.fromJson, order: 'sort_order'));
final directoryProvider = FutureProvider<List<DirectoryEntry>>((ref) => _list(ref, 'employee_directory', '*', DirectoryEntry.fromJson, order: 'full_name_ar'));

/// Lookups by id for tables/feeds.
final directoryByIdProvider = Provider<Map<String, DirectoryEntry>>(
  (ref) => {for (final e in ref.watch(directoryProvider).value ?? const <DirectoryEntry>[]) e.id: e},
);

extension NameX on DirectoryEntry {
  String name(String lang) => lang == 'en' && (fullNameEn?.isNotEmpty ?? false) ? fullNameEn! : fullNameAr;
}

extension BilingualName on ({String ar, String? en}) {
  String pick(String lang) => lang == 'en' && (en?.isNotEmpty ?? false) ? en! : ar;
}

String pickName(String lang, String ar, String? en) => lang == 'en' && (en?.isNotEmpty ?? false) ? en! : ar;

/// The signed-in user's company (weekend, timezone, settings).
final tenantProvider = FutureProvider<Tenant?>((ref) async {
  final session = ref.watch(sessionProvider);
  if (session?.tenantId == null) return null;
  final row = await ref.watch(supabaseProvider).from('tenants').select().eq('id', session!.tenantId!).maybeSingle();
  return row == null ? null : Tenant.fromJson(row);
});

/// Day-of-week keys used by `hybrid_schedule` (0 = Sunday).
const dowKeys = ['sun', 'mon', 'tue', 'wed', 'thu', 'fri', 'sat'];
