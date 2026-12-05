/// Route paths (design/README.md "Suggested routes").
abstract final class Routes {
  static const login = '/login';
  static const noAccess = '/no-access';
  static const consent = '/onboarding/location';

  // tabs
  static const home = '/';
  static const attendance = '/attendance';
  static const leaves = '/leaves';
  static const projects = '/projects';
  static const profile = '/profile';
  static const team = '/manager/team';

  // pushed screens
  static const verify = '/check/verify'; // ?type=in|out
  static const checkDone = '/check/done'; // /:id
  static const leaveNew = '/leaves/new';
  static const notifications = '/notifications';
  static const approvals = '/manager/approvals';

  /// Reachable without a session.
  static const public = {login};

  static bool isManagerOnly(String location) => location.startsWith('/manager');
}
