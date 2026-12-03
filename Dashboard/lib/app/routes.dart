/// Every page and tab is deep-linkable; filters live in query params.
abstract final class Routes {
  static const login = '/login';
  static const saLogin = '/sa/login';
  static const forgotPassword = '/forgot-password';
  static const setPassword = '/set-password';
  static const noAccess = '/no-access';

  static const overview = '/';
  static const employees = '/employees';
  static String employee(String id) => '/employees/$id';
  static const attendance = '/attendance';
  static const leaves = '/leaves';
  static const projects = '/projects';
  static const evaluations = '/evaluations';
  static const reports = '/reports';
  static const settings = '/settings';

  static const saTenants = '/sa/tenants';
  static String saTenant(String id) => '/sa/tenants/$id';
  static const saPlans = '/sa/plans';
  static const saUsage = '/sa/usage';
  static const saSupport = '/sa/support';

  static const public = {login, saLogin, forgotPassword, setPassword};
}
