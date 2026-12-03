import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/models.dart';
import '../../../core/supabase/supabase.dart';
import '../../auth/presentation/session_provider.dart';

typedef OverviewFilter = ({String? branchId, String? departmentId});

final tenantTodayProvider = FutureProvider.family<TenantToday, OverviewFilter>((ref, f) async {
  ref.watch(sessionProvider);
  final res = await ref.watch(supabaseProvider).rpc<dynamic>('tenant_today', params: {
    'p_branch': f.branchId,
    'p_department': f.departmentId,
  });
  return TenantToday.fromJson((res as Map).cast<String, dynamic>());
});

final tenantTrendProvider = FutureProvider.family<List<TrendPoint>, OverviewFilter>((ref, f) async {
  ref.watch(sessionProvider);
  final res = await ref.watch(supabaseProvider).rpc<dynamic>('tenant_trend', params: {
    'p_days': 14,
    'p_branch': f.branchId,
    'p_department': f.departmentId,
  });
  return (res as List).map((e) => TrendPoint.fromJson((e as Map).cast<String, dynamic>())).toList();
});
