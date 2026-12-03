part of 'profile_tabs.dart';

class ProjectsTab extends StatelessWidget {
  const ProjectsTab({super.key, required this.profile});
  final EmployeeProfile profile;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lang = context.lang;
    return HrCard(
      title: l.profileTabProjects,
      child: profile.projects.isEmpty
          ? const HrEmpty()
          : HrDataTable(
              minWidth: 640,
              columns: [
                HrColumn(l.profileTabProjects, size: ColumnSize.L),
                HrColumn(l.employeesFieldJobTitle),
                HrColumn(l.leavesColDates),
                HrColumn(l.reportsColWorkedHours, numeric: true),
                HrColumn(l.profileColStatus),
              ],
              rows: [
                for (final p in profile.projects)
                  [
                    Text(p.name, overflow: TextOverflow.ellipsis),
                    Text(p.role ?? '—'),
                    Text([if (p.joinedOn != null) Fmt.monthYear(p.joinedOn!, lang), if (p.leftOn != null) Fmt.monthYear(p.leftOn!, lang)].join(' – ')),
                    Text(Fmt.number((p.minutes / 60).round(), lang)),
                    HrStatusChip(
                      label: p.status == 'completed' ? l.statusApproved : l.profileProjectOngoing,
                      tone: p.status == 'completed' ? HrTone.ok : HrTone.brand,
                    ),
                  ],
              ],
            ),
    );
  }
}

class EvaluationsTab extends StatelessWidget {
  const EvaluationsTab({super.key, required this.profile});
  final EmployeeProfile profile;

  static const groups = ['projects', 'kpis', 'discipline', 'behavior'];

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    if (profile.evaluations.isEmpty) return const HrCard(child: HrEmpty());
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final e in profile.evaluations) ...[
        HrCard(
          title: e.cycleName ?? Fmt.monthYear(e.periodStart, lang),
          trailing: Text(Fmt.number(e.total.round(), lang), style: HrType.displayStat.copyWith(color: c.primary)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (final g in groups)
              if (e.breakdown[g] != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: HrSpace.s8),
                  child: Row(children: [
                    Expanded(child: Text(switch (g) {
                      'projects' => l.evalGroupProjects,
                      'kpis' => l.evalGroupKpis,
                      'discipline' => l.evalGroupDiscipline,
                      _ => l.evalGroupBehavior,
                    }, style: HrType.bodySmall.copyWith(color: c.textSecondary))),
                    Text(Fmt.number((e.breakdown[g] as num).round(), lang), style: HrType.bodyStrong.copyWith(color: c.textPrimary)),
                  ]),
                ),
            if (e.note != null) ...[
              const Divider(),
              Text(e.note!, style: HrType.bodySmall.copyWith(color: c.textPrimary)),
            ],
          ]),
        ),
        const SizedBox(height: HrSpace.s16),
      ],
    ]);
  }
}

class AuditTab extends ConsumerWidget {
  const AuditTab({super.key, required this.employeeId});
  final String employeeId;

  static String changes(AuditEntry e) {
    final before = e.before ?? const {};
    final after = e.after ?? const {};
    final keys = {...before.keys, ...after.keys}.where((k) => !const {'id', 'tenant_id', 'created_at'}.contains(k) && '${before[k]}' != '${after[k]}');
    return keys.take(4).map((k) => '$k: ${before[k] ?? '—'} → ${after[k] ?? '—'}').join(' · ');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.lang;
    final audit = ref.watch(employeeAuditProvider(employeeId));
    return HrCard(
      title: l.profileTabAudit,
      child: HrAsync(
        value: audit,
        onRetry: () => ref.invalidate(employeeAuditProvider(employeeId)),
        data: (rows) => rows.isEmpty
            ? const HrEmpty()
            : HrDataTable(
                minWidth: 760,
                columns: [
                  HrColumn(l.settingsAuditAt),
                  HrColumn(l.settingsAuditAction, size: ColumnSize.S),
                  HrColumn(l.settingsAuditEntity),
                  HrColumn(l.commonNote, size: ColumnSize.L),
                ],
                rows: [
                  for (final e in rows)
                    [
                      Text('${Fmt.shortDate(e.at, lang)} ${Fmt.time(e.at, lang)}'),
                      Text(e.action),
                      Text(e.entity),
                      Text(changes(e), overflow: TextOverflow.ellipsis, maxLines: 2),
                    ],
                ],
              ),
      ),
    );
  }
}

/// Reset device binding (confirm, audited server-side) and approve a pending device.
class ProfileDeviceActions extends ConsumerWidget {
  const ProfileDeviceActions({super.key, required this.profile});
  final EmployeeProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final id = profile.employee.id;
    Future<void> run(Future<void> Function() action, String done) async {
      try {
        await action();
        ref.invalidate(employeeProfileProvider(id));
        if (context.mounted) showHrSnack(context, done);
      } catch (_) {
        if (context.mounted) showHrSnack(context, l.commonErrorBody, error: true);
      }
    }

    return Wrap(spacing: HrSpace.s8, children: [
      if (profile.pendingDevice != null)
        HrControlButton(
          label: '${l.profileApproveDevice} · ${profile.pendingDevice!.model ?? ''}',
          icon: Icons.phonelink_setup,
          onPressed: () async {
            final note = await showHrConfirm(context, title: l.profileApproveDevice, body: profile.pendingDevice!.model, confirmLabel: l.commonApprove);
            if (note == null) return;
            await run(() => ref.read(supabaseProvider).rpc<dynamic>('approve_device_change', params: {'p_device': profile.pendingDevice!.id, 'p_approve': true, 'p_note': note}), l.attendanceApproved);
          },
        ),
      HrControlButton(
        label: l.profileResetDevice,
        icon: Icons.phonelink_erase,
        onPressed: () async {
          final note = await showHrConfirm(context, title: l.profileResetDevice, body: l.profileResetDeviceConfirm, confirmLabel: l.profileResetDevice, destructive: true);
          if (note == null) return;
          await run(() => ref.read(supabaseProvider).rpc<dynamic>('reset_device_binding', params: {'p_employee': id}), l.profileResetDeviceDone);
        },
      ),
    ]);
  }
}
