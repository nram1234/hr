import 'package:dashboard/core/models/enums.dart';
import 'package:dashboard/core/models/org.dart';
import 'package:dashboard/features/auth/data/auth_repository.dart';
import 'package:dashboard/features/auth/domain/session.dart';
import 'package:dashboard/features/auth/presentation/session_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const hrSession = AppSession(userId: 'u-hr', email: 'hala@x.test', tenantId: 't1', employeeId: 'e-hr', roles: {AppRole.employee, AppRole.hr, AppRole.companyAdmin});
const execSession = AppSession(userId: 'u-ex', email: 'amr@x.test', tenantId: 't1', employeeId: 'e-ex', roles: {AppRole.employee, AppRole.executive});

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.session, this.validCode = 'NILE-TECH', this.password = 'secret123'});
  AppSession? session;
  final String validCode;
  final String password;
  int signOuts = 0;

  @override
  Stream<AuthState> get changes => const Stream.empty();
  @override
  AppSession? get current => session;
  @override
  Future<TenantBranding?> tenantByCode(String code) async =>
      code.toUpperCase() == validCode ? const TenantBranding(id: 't1', code: 'NILE-TECH', name: 'نايل تك') : null;
  @override
  Future<AppSession> signIn({String? companyCode, required String email, required String password}) async {
    if (companyCode != null && await tenantByCode(companyCode) == null) throw const SignInException(SignInFailure.companyNotFound);
    if (password != this.password) throw const SignInException(SignInFailure.invalidCredentials);
    return session = hrSession;
  }
  @override
  Future<void> signOut() async {
    signOuts++;
    session = null;
  }
  @override
  Future<void> sendPasswordReset(String email, {String? redirectTo}) async {}
  @override
  Future<void> setPassword(String password) async {}
}

class FixedSession extends SessionController {
  FixedSession(this.value);
  final AppSession? value;
  @override
  AppSession? build() => value;
}
