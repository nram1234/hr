import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes.dart';
import '../../../../core/data/reference_data.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/models/models.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/session_provider.dart';
import '../../data/profile_repository.dart';
import '../employee_actions.dart';
import 'profile_tabs.dart';

/// Employee profile (design: EmployeeProfile.dc.html). Tab in the URL (?tab=overview|attendance|leaves|projects|evaluations|audit).
class EmployeeProfilePage extends ConsumerWidget {
  const EmployeeProfilePage({super.key, required this.employeeId, this.tab = 'overview'});
  final String employeeId;
  final String tab;

  static const tabs = ['overview', 'attendance', 'leaves', 'projects', 'evaluations', 'audit'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final profile = ref.watch(employeeProfileProvider(employeeId));
    final session = ref.watch(sessionProvider);
    final index = tabs.indexOf(tab).clamp(0, tabs.length - 1);

    return HrAsync(
      value: profile,
      onRetry: () => ref.invalidate(employeeProfileProvider(employeeId)),
      data: (p) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            label: l.navEmployees,
            child: Row(children: [
              TextButton(onPressed: () => context.go(Routes.employees), child: Text(l.navEmployees)),
              Text('/ ${pickName(context.lang, p.employee.fullNameAr, p.employee.fullNameEn)}', style: HrType.bodySmall.copyWith(color: c.textSecondary)),
            ]),
          ),
          const SizedBox(height: HrSpace.s8),
          ProfileHeader(profile: p, readOnly: session?.readOnly ?? true),
          const SizedBox(height: HrSpace.s16),
          HrTabs(
            labels: [l.profileTabOverview, l.profileTabAttendance, l.profileTabLeaves, l.profileTabProjects, l.profileTabEvaluations, if (session?.isHr ?? false) l.profileTabAudit],
            index: index,
            onChanged: (i) => context.go(Uri(path: Routes.employee(employeeId), queryParameters: i == 0 ? null : {'tab': tabs[i]}).toString()),
          ),
          const SizedBox(height: HrSpace.s20),
          switch (tabs[index]) {
            'attendance' => AttendanceTab(profile: p),
            'leaves' => LeavesTab(profile: p),
            'projects' => ProjectsTab(profile: p),
            'evaluations' => EvaluationsTab(profile: p),
            'audit' => AuditTab(employeeId: employeeId),
            _ => OverviewTab(profile: p),
          },
        ],
      ),
    );
  }
}

class ProfileHeader extends ConsumerWidget {
  const ProfileHeader({super.key, required this.profile, required this.readOnly});
  final EmployeeProfile profile;
  final bool readOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final e = profile.employee;
    final dept = (ref.watch(departmentsProvider).value ?? const <Department>[]).where((d) => d.id == e.departmentId).firstOrNull;
    final manager = ref.watch(directoryByIdProvider)[e.managerId];
    final today = profile.today;
    final status = today == null || today.status == DayStatus.pending ? DayStatus.notYet : today.status;
    final meta = [
      [e.jobTitle, if (dept != null) pickName(lang, dept.nameAr, dept.nameEn)].whereType<String>().join(' · '),
      if (manager != null) l.profileManager(manager.name(lang)),
      if (e.workType == WorkType.hybrid && e.hybridSchedule != null)
        '${e.workType.label(l)}: ${[for (var d = 0; d < 7; d++) if (e.hybridSchedule![dowKeys[d]] == 'office') dowLabel(l, d)].join('، ')}'
      else
        e.workType.label(l),
      if (e.hiredAt != null) l.profileHiredSince(Fmt.shortDate(e.hiredAt!, lang) + Fmt.digits(' ${e.hiredAt!.year}', lang)),
    ].where((s) => s.isNotEmpty);

    return HrCard(
      padding: const EdgeInsets.all(HrSpace.s20),
      child: Wrap(
        spacing: HrSpace.s20,
        runSpacing: HrSpace.s16,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(mainAxisSize: MainAxisSize.min, children: [
            HrAvatar(name: e.fullNameAr, size: 64),
            const SizedBox(width: HrSpace.s16),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Wrap(spacing: HrSpace.s12, crossAxisAlignment: WrapCrossAlignment.center, children: [
                Text(pickName(lang, e.fullNameAr, e.fullNameEn), style: HrType.titleMedium.copyWith(color: c.textPrimary)),
                HrStatusChip(
                  label: today?.firstIn == null ? status.label(l) : '${status.label(l)} · ${Fmt.time(today!.firstIn, lang)}',
                  tone: status.tone,
                ),
              ]),
              const SizedBox(height: HrSpace.s4),
              for (final m in meta) Text(m, style: HrType.bodySmall.copyWith(color: c.textSecondary)),
            ]),
          ]),
          if (!readOnly)
            Wrap(spacing: HrSpace.s8, runSpacing: HrSpace.s8, children: [
              ProfileDeviceActions(profile: profile),
              HrPrimaryButton(
                label: l.profileEdit,
                icon: Icons.edit_outlined,
                onPressed: () async {
                  final saved = await openEmployeeForm(context, employeeId: e.id);
                  if (saved != null) ref.invalidate(employeeProfileProvider(e.id));
                },
              ),
            ]),
        ],
      ),
    );
  }
}
