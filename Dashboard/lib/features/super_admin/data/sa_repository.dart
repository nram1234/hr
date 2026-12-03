import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/models/models.dart';
import '../../../core/supabase/supabase.dart';
import '../../auth/presentation/session_provider.dart';
import '../../employees/data/employees_repository.dart' show InviteUnavailable;

typedef SaFilter = ({String search, TenantStatus? status});

String statusWire(TenantStatus s) => switch (s) {
      TenantStatus.pastDue => 'past_due',
      _ => s.name,
    };

final saTenantsProvider = FutureProvider.family<SaTenantList, SaFilter>((ref, f) async {
  ref.watch(sessionProvider);
  final res = await ref.watch(supabaseProvider).rpc<dynamic>('sa_list_tenants', params: {
    'p_search': f.search.isEmpty ? null : f.search,
    'p_status': f.status == null ? null : statusWire(f.status!),
  });
  return SaTenantList.fromJson((res as Map).cast<String, dynamic>());
});

final saTenantDetailProvider = FutureProvider.family<SaTenantDetail, String>((ref, id) async {
  ref.watch(sessionProvider);
  final res = await ref.watch(supabaseProvider).rpc<dynamic>('sa_tenant_detail', params: {'p_tenant': id});
  return SaTenantDetail.fromJson((res as Map).cast<String, dynamic>());
});

final plansProvider = FutureProvider<List<Plan>>((ref) async {
  ref.watch(sessionProvider);
  final rows = await ref.watch(supabaseProvider).from('plans').select().order('sort_order');
  return rows.map(Plan.fromJson).toList();
});

final saActionsProvider = Provider<SaActions>(SaActions.new);

class SaActions {
  SaActions(this._ref);
  final Ref _ref;
  SupabaseClient get _db => _ref.read(supabaseProvider);

  Future<({String tenantId, String code, String adminEmployeeId})> createTenant({
    required String name,
    String? nameEn,
    required String code,
    required String country,
    required String timezone,
    required String planCode,
    required int trialDays,
    required String adminName,
    required String adminEmail,
  }) async {
    final res = (await _db.rpc<dynamic>('sa_create_tenant', params: {
      'p_name': name,
      'p_name_en': nameEn,
      'p_code': code,
      'p_country': country,
      'p_timezone': timezone,
      'p_plan_code': planCode,
      'p_trial_days': trialDays,
      'p_admin_name': adminName,
      'p_admin_email': adminEmail,
    }) as Map)
        .cast<String, dynamic>();
    _ref.invalidate(saTenantsProvider);
    return (tenantId: res['tenant_id'] as String, code: res['code'] as String, adminEmployeeId: res['admin_employee_id'] as String);
  }

  /// Invites the new company admin (tenant_admin mode of invite-employees).
  Future<void> inviteAdmin(String employeeId, {String? redirectTo}) async {
    try {
      await _db.functions.invoke('invite-employees', body: {'employee_ids': [employeeId], 'tenant_admin': true, 'redirect_to': ?redirectTo});
    } on FunctionException catch (e) {
      if (e.status == 404) throw const InviteUnavailable();
      rethrow;
    }
  }

  Future<void> setStatus(String tenantId, TenantStatus status, {String? reason}) async {
    await _db.rpc<dynamic>('sa_set_tenant_status', params: {'p_tenant': tenantId, 'p_status': statusWire(status), 'p_reason': reason});
    _ref
      ..invalidate(saTenantsProvider)
      ..invalidate(saTenantDetailProvider(tenantId));
  }

  Future<void> changePlan(String tenantId, String planCode, int seats) async {
    await _db.rpc<dynamic>('sa_change_plan', params: {'p_tenant': tenantId, 'p_plan_code': planCode, 'p_seats': seats});
    _ref
      ..invalidate(saTenantsProvider)
      ..invalidate(saTenantDetailProvider(tenantId));
  }
}
