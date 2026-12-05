import '../../../core/models/models.dart';

/// Who is using the app right now (derived from the Supabase session + JWT claims).
class AppSession {
  const AppSession({required this.userId, required this.claims});

  final String userId;
  final JwtClaims claims;

  bool get hasTenant => claims.hasTenant;
  bool get isManager => claims.isManager;

  @override
  bool operator ==(Object other) => other is AppSession && other.userId == userId && other.claims == claims;

  @override
  int get hashCode => Object.hash(userId, claims);
}
