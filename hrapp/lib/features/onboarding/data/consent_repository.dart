import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../auth/presentation/session_provider.dart';

/// `location_consents` (BACKEND_API §3): the employee inserts their own row per consent text version.
abstract interface class ConsentRepository {
  Future<bool> hasAccepted(String version);
  Future<void> accept({required String version, required String platform, String? appVersion});
}

class SupabaseConsentRepository implements ConsentRepository {
  SupabaseConsentRepository(this._client, this._tenantId, this._employeeId);

  final SupabaseClient _client;
  final String _tenantId;
  final String _employeeId;

  @override
  Future<bool> hasAccepted(String version) async {
    final rows = await _client
        .from('location_consents')
        .select('id')
        .eq('employee_id', _employeeId)
        .eq('text_version', version)
        .limit(1);
    return rows.isNotEmpty;
  }

  @override
  Future<void> accept({required String version, required String platform, String? appVersion}) => _client
      .from('location_consents')
      .upsert(
        {
          'tenant_id': _tenantId,
          'employee_id': _employeeId,
          'text_version': version,
          'platform': platform,
          'app_version': ?appVersion,
        },
        onConflict: 'employee_id,text_version',
        ignoreDuplicates: true,
      );
}

final consentRepositoryProvider = Provider<ConsentRepository?>((ref) {
  final claims = ref.watch(sessionProvider)?.claims;
  if (claims == null || !claims.hasTenant) return null;
  return SupabaseConsentRepository(Supabase.instance.client, claims.tenantId!, claims.employeeId!);
});
