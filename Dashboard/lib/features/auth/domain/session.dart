import 'dart:convert';

import '../../../core/models/enums.dart';

/// Who is signed in, from the JWT custom claims (BACKEND_API §1).
class AppSession {
  const AppSession({
    required this.userId,
    required this.email,
    this.tenantId,
    this.employeeId,
    this.roles = const {},
    this.platformAdmin = false,
  });

  final String userId;
  final String? email;
  final String? tenantId;
  final String? employeeId;
  final Set<AppRole> roles;
  final bool platformAdmin;

  bool get isHr => roles.contains(AppRole.hr) || roles.contains(AppRole.companyAdmin);
  bool get isCompanyAdmin => roles.contains(AppRole.companyAdmin);
  bool get isExecutive => roles.contains(AppRole.executive);

  /// May open the tenant dashboard (HR, company admin, executive).
  bool get canUseDashboard => tenantId != null && (isHr || isExecutive);

  /// Executives read everything but change nothing.
  bool get readOnly => !isHr;

  static AppSession fromAccessToken({required String userId, String? email, required String accessToken}) {
    final claims = decodeJwt(accessToken);
    final roles = <AppRole>{
      for (final r in (claims['roles'] as List<dynamic>? ?? const [])) ?AppRoleX.parse(r.toString()),
    };
    return AppSession(
      userId: userId,
      email: email,
      tenantId: claims['tenant_id'] as String?,
      employeeId: claims['employee_id'] as String?,
      roles: roles,
      platformAdmin: claims['platform_admin'] == true,
    );
  }

  static Map<String, dynamic> decodeJwt(String token) {
    final parts = token.split('.');
    if (parts.length != 3) return const {};
    try {
      final payload = utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
      return (jsonDecode(payload) as Map).cast<String, dynamic>();
    } on FormatException {
      return const {};
    }
  }
}
