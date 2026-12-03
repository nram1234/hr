import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/data/reference_data.dart';
import '../../../core/models/models.dart';
import '../../../core/supabase/supabase.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>(SettingsRepository.new);

/// Writes for the Settings pages. Every change is audited server-side (A-16).
class SettingsRepository {
  SettingsRepository(this._ref);
  final Ref _ref;
  SupabaseClient get _db => _ref.read(supabaseProvider);

  static String ewkt(double lat, double lng) => 'SRID=4326;POINT($lng $lat)';

  Map<String, dynamic> _site(Site s) => {
        'branch_id': s.branchId,
        'name_ar': s.nameAr,
        'name_en': s.nameEn,
        'kind': s.kind.name,
        'location': ewkt(s.lat, s.lng),
        'radius_m': s.radiusM,
        'address': s.address,
        'client_name': s.clientName,
        'allowed_methods': [for (final m in s.allowedMethods) m.name],
        'out_of_zone_policy': s.outOfZonePolicy?.name,
        'accuracy_limit_m': s.accuracyLimitM,
        'active': s.active,
      };

  Future<String> saveSite(Site s, {required bool isNew}) async {
    if (isNew) {
      final row = await _db.from('sites').insert({..._site(s), 'tenant_id': s.tenantId}).select('id').single();
      _ref.invalidate(sitesProvider);
      return row['id'] as String;
    }
    await _db.from('sites').update(_site(s)).eq('id', s.id);
    _ref.invalidate(sitesProvider);
    return s.id;
  }

  Future<void> saveShift(Shift s, {required bool isNew}) async {
    final data = {
      'name_ar': s.nameAr,
      'name_en': s.nameEn,
      'flexible': s.flexible,
      'start_time': s.flexible ? null : s.startTime,
      'end_time': s.flexible ? null : s.endTime,
      'required_minutes': s.flexible ? s.requiredMinutes : null,
      'grace_minutes': s.graceMinutes,
      'break_minutes': s.breakMinutes,
      'work_days': s.workDays,
      'active': s.active,
    };
    if (isNew) {
      await _db.from('shifts').insert({...data, 'tenant_id': s.tenantId});
    } else {
      await _db.from('shifts').update(data).eq('id', s.id);
    }
    _ref.invalidate(shiftsProvider);
  }

  Future<void> saveLeaveType(LeaveType t, {required bool isNew}) async {
    final data = {
      'code': t.code,
      'name_ar': t.nameAr,
      'name_en': t.nameEn,
      'paid': t.paid,
      'tracks_balance': t.tracksBalance,
      'requires_attachment': t.requiresAttachment,
      'requires_hr_approval': t.requiresHrApproval,
      'counts_weekends': t.countsWeekends,
      'allows_half_day': t.allowsHalfDay,
      'accrual': t.accrual,
      'carry_over_max': t.carryOverMax,
      'expires_after_months': t.expiresAfterMonths,
      'max_days_per_request': t.maxDaysPerRequest,
      'active': t.active,
    };
    if (isNew) {
      await _db.from('leave_types').insert({...data, 'tenant_id': t.tenantId, 'sort_order': t.sortOrder});
    } else {
      await _db.from('leave_types').update(data).eq('id', t.id);
    }
    _ref.invalidate(leaveTypesProvider);
  }

  /// Company admin: profile fields + settings jsonb (plan/status are platform-controlled).
  Future<void> saveTenant(Tenant t) async {
    await _db.from('tenants').update({
      'name': t.name,
      'name_en': t.nameEn,
      'timezone': t.timezone,
      'default_locale': t.defaultLocale,
      'weekend_days': t.weekendDays,
      'settings': t.settings,
    }).eq('id', t.id);
    _ref.invalidate(tenantProvider);
  }

  Future<List<Map<String, dynamic>>> roles() async => List<Map<String, dynamic>>.from(await _db.from('user_roles').select('id,user_id,role'));

  Future<void> setRole(String tenantId, String userId, AppRole role, bool on) async {
    if (on) {
      await _db.from('user_roles').upsert({'tenant_id': tenantId, 'user_id': userId, 'role': role.wire}, onConflict: 'tenant_id,user_id,role', ignoreDuplicates: true);
    } else {
      await _db.from('user_roles').delete().eq('user_id', userId).eq('role', role.wire);
    }
  }
}
