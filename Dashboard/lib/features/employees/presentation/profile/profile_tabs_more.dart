part of 'profile_tabs.dart';

// D-15: projects, evaluations, audit tabs and device actions.
class ProjectsTab extends StatelessWidget {
  const ProjectsTab({super.key, required this.profile});
  final EmployeeProfile profile;
  @override
  Widget build(BuildContext context) => ProjectsCard(projects: profile.projects);
}

class EvaluationsTab extends StatelessWidget {
  const EvaluationsTab({super.key, required this.profile});
  final EmployeeProfile profile;
  @override
  Widget build(BuildContext context) => const HrCard(child: HrEmpty());
}

class AuditTab extends StatelessWidget {
  const AuditTab({super.key, required this.employeeId});
  final String employeeId;
  @override
  Widget build(BuildContext context) => const HrCard(child: HrEmpty());
}

class ProfileDeviceActions extends StatelessWidget {
  const ProfileDeviceActions({super.key, required this.profile});
  final EmployeeProfile profile;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
