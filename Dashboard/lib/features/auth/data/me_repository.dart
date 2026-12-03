import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/supabase/supabase.dart';
import '../presentation/session_provider.dart';

/// Signed-in person + company, for the sidebar footer and headers.
class Me {
  const Me({required this.nameAr, this.nameEn, this.jobTitle, this.tenantName, this.tenantNameEn, this.tenantCode});
  final String nameAr;
  final String? nameEn;
  final String? jobTitle;
  final String? tenantName;
  final String? tenantNameEn;
  final String? tenantCode;
}

final meProvider = FutureProvider<Me?>((ref) async {
  final session = ref.watch(sessionProvider);
  if (session == null) return null;
  final db = ref.watch(supabaseProvider);
  if (session.platformAdmin && session.tenantId == null) {
    return Me(nameAr: session.email ?? '');
  }
  final emp = await db
      .from('employees')
      .select('full_name_ar,full_name_en,job_title')
      .eq('id', session.employeeId!)
      .maybeSingle();
  final tenant = await db.from('tenants').select('name,name_en,code').eq('id', session.tenantId!).maybeSingle();
  return Me(
    nameAr: emp?['full_name_ar'] as String? ?? session.email ?? '',
    nameEn: emp?['full_name_en'] as String?,
    jobTitle: emp?['job_title'] as String?,
    tenantName: tenant?['name'] as String?,
    tenantNameEn: tenant?['name_en'] as String?,
    tenantCode: tenant?['code'] as String?,
  );
});
