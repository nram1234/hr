import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/supabase/supabase.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/presentation/session_provider.dart';
import '../../employees/presentation/employee_actions.dart' show dowLabel;
import '../data/settings_repository.dart';

const managedRoles = [AppRole.teamLead, AppRole.projectManager, AppRole.hr, AppRole.companyAdmin, AppRole.executive];

String roleLabel(AppLocalizations l, AppRole r) => switch (r) {
      AppRole.employee => l.roleEmployee,
      AppRole.teamLead => l.roleTeamLead,
      AppRole.projectManager => l.roleProjectManager,
      AppRole.hr => l.roleHr,
      AppRole.companyAdmin => l.roleCompanyAdmin,
      AppRole.executive => l.roleExecutive,
    };

class RoleRow {
  const RoleRow({required this.employeeId, required this.nameAr, this.nameEn, this.userId, this.roles = const {}});
  final String employeeId;
  final String nameAr;
  final String? nameEn;
  final String? userId;
  final Set<AppRole> roles;
}

final roleRowsProvider = FutureProvider<List<RoleRow>>((ref) async {
  ref.watch(sessionProvider);
  final db = ref.watch(supabaseProvider);
  final emps = await db.from('employees').select('id,full_name_ar,full_name_en,user_id,status').neq('status', 'terminated').order('full_name_ar');
  final roles = await db.from('user_roles').select('user_id,role');
  final byUser = <String, Set<AppRole>>{};
  for (final r in roles) {
    final role = AppRoleX.parse(r['role'] as String);
    if (role != null) byUser.putIfAbsent(r['user_id'] as String, () => {}).add(role);
  }
  return [
    for (final e in emps)
      RoleRow(
        employeeId: e['id'] as String,
        nameAr: e['full_name_ar'] as String,
        nameEn: e['full_name_en'] as String?,
        userId: e['user_id'] as String?,
        roles: byUser[e['user_id']] ?? const {},
      ),
  ];
});

/// Roles & permissions — company admin only (RLS enforces it; others see read-only).
class RolesTab extends ConsumerWidget {
  const RolesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final session = ref.watch(sessionProvider);
    final canEdit = session?.isCompanyAdmin ?? false;
    final rows = ref.watch(roleRowsProvider);
    return HrCard(
      title: l.settingsTabRoles,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(canEdit ? l.settingsRolesHint : l.settingsAdminOnly, style: HrType.caption.copyWith(color: c.textSecondary)),
        const SizedBox(height: HrSpace.s12),
        HrAsync(
          value: rows,
          onRetry: () => ref.invalidate(roleRowsProvider),
          data: (list) => HrDataTable(
            columns: [HrColumn(l.leavesColEmployee, size: ColumnSize.L), for (final r in managedRoles) HrColumn(roleLabel(l, r), size: ColumnSize.S)],
            rows: [
              for (final row in list)
                [
                  Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(pickName(lang, row.nameAr, row.nameEn), style: HrType.label.copyWith(color: c.textPrimary)),
                    if (row.userId == null) Text(l.employeesInvited, style: HrType.caption.copyWith(color: c.textTertiary)),
                  ]),
                  for (final r in managedRoles)
                    Checkbox(
                      value: row.roles.contains(r),
                      semanticLabel: '${pickName(lang, row.nameAr, row.nameEn)} · ${roleLabel(l, r)}',
                      onChanged: !canEdit || row.userId == null || (row.userId == session?.userId && r == AppRole.companyAdmin)
                          ? null
                          : (v) async {
                              try {
                                await ref.read(settingsRepositoryProvider).setRole(session!.tenantId!, row.userId!, r, v ?? false);
                                ref.invalidate(roleRowsProvider);
                              } catch (_) {
                                if (context.mounted) showHrSnack(context, l.commonErrorBody, error: true);
                              }
                            },
                    ),
                ],
            ],
          ),
        ),
      ]),
    );
  }
}

/// Anti-cheat defaults (tenants.settings): accuracy, default radius, out-of-zone policy, offline window, grace, retention.
class AntiCheatTab extends ConsumerWidget {
  const AntiCheatTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tenant = ref.watch(tenantProvider);
    return HrAsync(value: tenant, onRetry: () => ref.invalidate(tenantProvider), data: (t) => t == null ? const HrEmpty() : _AntiCheatForm(tenant: t));
  }
}

class _AntiCheatForm extends ConsumerStatefulWidget {
  const _AntiCheatForm({required this.tenant});
  final Tenant tenant;
  @override
  ConsumerState<_AntiCheatForm> createState() => _AntiCheatFormState();
}

class _AntiCheatFormState extends ConsumerState<_AntiCheatForm> {
  late final Map<String, dynamic> _geo = Map<String, dynamic>.from((widget.tenant.settings['geofence'] as Map?) ?? const {});
  late final _accuracy = TextEditingController(text: '${_geo['accuracy_limit_m'] ?? 50}');
  late final _radius = TextEditingController(text: '${_geo['radius_m'] ?? 100}');
  late final _offline = TextEditingController(text: '${widget.tenant.settings['offline_window_hours'] ?? 12}');
  late final _grace = TextEditingController(text: '${widget.tenant.settings['grace_minutes'] ?? 15}');
  late final _retention = TextEditingController(text: '${widget.tenant.settings['location_retention_days'] ?? 90}');
  late String _policy = (_geo['out_of_zone_policy'] as String?) ?? 'exception';
  bool _busy = false;

  @override
  void dispose() {
    for (final c in [_accuracy, _radius, _offline, _grace, _retention]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l = context.l10n;
    int? n(TextEditingController c, int min, int max) {
      final v = int.tryParse(c.text.trim());
      return v == null || v < min || v > max ? null : v;
    }

    final accuracy = n(_accuracy, 5, 500), radius = n(_radius, 50, 300), offline = n(_offline, 0, 72), grace = n(_grace, 0, 240), retention = n(_retention, 7, 365);
    if ([accuracy, radius, offline, grace, retention].contains(null)) {
      showHrSnack(context, l.importErrInvalid, error: true);
      return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(settingsRepositoryProvider).saveTenant(widget.tenant.copyWith(settings: {
        ...widget.tenant.settings,
        'geofence': {..._geo, 'accuracy_limit_m': accuracy, 'radius_m': radius, 'out_of_zone_policy': _policy},
        'offline_window_hours': offline,
        'grace_minutes': grace,
        'location_retention_days': retention,
      }));
      if (mounted) showHrSnack(context, l.settingsSaved);
    } catch (_) {
      if (mounted) showHrSnack(context, l.commonErrorBody, error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final canEdit = ref.watch(sessionProvider)?.isCompanyAdmin ?? false;
    Widget field(TextEditingController ctrl, String label) => SizedBox(
          width: 260,
          child: TextField(controller: ctrl, enabled: canEdit, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: label)),
        );
    return HrCard(
      title: l.settingsTabAntiCheat,
      trailing: canEdit ? HrPrimaryButton(label: l.commonSave, busy: _busy, onPressed: _save) : null,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (!canEdit) Padding(padding: const EdgeInsets.only(bottom: HrSpace.s12), child: Text(l.settingsAdminOnly, style: HrType.caption.copyWith(color: c.textSecondary))),
        Wrap(spacing: HrSpace.s12, runSpacing: HrSpace.s12, children: [
          field(_accuracy, l.settingsAntiCheatAccuracy),
          field(_radius, l.settingsAntiCheatDefaultRadius),
          field(_offline, l.settingsAntiCheatOffline),
          field(_grace, l.settingsAntiCheatGrace),
          field(_retention, l.settingsAntiCheatRetention),
        ]),
        const SizedBox(height: HrSpace.s16),
        Text(l.settingsAntiCheatPolicy, style: HrType.label.copyWith(color: c.textPrimary)),
        RadioGroup<String>(
          groupValue: _policy,
          onChanged: (v) {
            if (canEdit && v != null) setState(() => _policy = v);
          },
          child: Column(children: [
            RadioListTile<String>(contentPadding: EdgeInsets.zero, value: 'reject', title: Text(l.settingsOutOfZoneReject, style: HrType.bodySmall)),
            RadioListTile<String>(contentPadding: EdgeInsets.zero, value: 'exception', title: Text(l.settingsOutOfZoneException, style: HrType.bodySmall)),
          ]),
        ),
        const SizedBox(height: HrSpace.s8),
        for (final note in [l.settingsAntiCheatMock, l.settingsAntiCheatDevice, l.profilePrivacyNote])
          Padding(
            padding: const EdgeInsets.only(bottom: HrSpace.s8),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.shield_outlined, size: 16, color: c.primary),
              const SizedBox(width: HrSpace.s8),
              Expanded(child: Text(note, style: HrType.bodySmall.copyWith(color: c.textSecondary))),
            ]),
          ),
      ]),
    );
  }
}

/// Company profile: name, English name, code (read-only), timezone, default language, weekend days.
class CompanyTab extends ConsumerWidget {
  const CompanyTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tenant = ref.watch(tenantProvider);
    return HrAsync(value: tenant, onRetry: () => ref.invalidate(tenantProvider), data: (t) => t == null ? const HrEmpty() : _CompanyForm(tenant: t));
  }
}

class _CompanyForm extends ConsumerStatefulWidget {
  const _CompanyForm({required this.tenant});
  final Tenant tenant;
  @override
  ConsumerState<_CompanyForm> createState() => _CompanyFormState();
}

class _CompanyFormState extends ConsumerState<_CompanyForm> {
  static const timezones = ['Africa/Cairo', 'Asia/Riyadh', 'Asia/Dubai', 'Asia/Kuwait', 'Asia/Qatar', 'Asia/Bahrain', 'Asia/Muscat', 'Asia/Amman', 'Europe/London'];
  late final _name = TextEditingController(text: widget.tenant.name);
  late final _nameEn = TextEditingController(text: widget.tenant.nameEn ?? '');
  late String _tz = widget.tenant.timezone;
  late String _locale = widget.tenant.defaultLocale;
  late final Set<int> _weekend = {...widget.tenant.weekendDays};
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _nameEn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final canEdit = ref.watch(sessionProvider)?.isCompanyAdmin ?? false;
    return HrCard(
      title: l.settingsTabCompany,
      trailing: canEdit
          ? HrPrimaryButton(
              label: l.commonSave,
              busy: _busy,
              onPressed: () async {
                if (_name.text.trim().isEmpty) return;
                setState(() => _busy = true);
                try {
                  await ref.read(settingsRepositoryProvider).saveTenant(widget.tenant.copyWith(
                        name: _name.text.trim(),
                        nameEn: _nameEn.text.trim().isEmpty ? null : _nameEn.text.trim(),
                        timezone: _tz,
                        defaultLocale: _locale,
                        weekendDays: (_weekend.toList()..sort()),
                      ));
                  if (context.mounted) showHrSnack(context, l.settingsSaved);
                } catch (_) {
                  if (context.mounted) showHrSnack(context, l.commonErrorBody, error: true);
                } finally {
                  if (mounted) setState(() => _busy = false);
                }
              },
            )
          : null,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (!canEdit) Padding(padding: const EdgeInsets.only(bottom: HrSpace.s12), child: Text(l.settingsAdminOnly, style: HrType.caption.copyWith(color: c.textSecondary))),
        Wrap(spacing: HrSpace.s12, runSpacing: HrSpace.s12, children: [
          SizedBox(width: 280, child: TextField(controller: _name, enabled: canEdit, decoration: InputDecoration(labelText: l.settingsCompanyName))),
          SizedBox(width: 280, child: TextField(controller: _nameEn, enabled: canEdit, decoration: InputDecoration(labelText: l.settingsCompanyNameEn))),
          SizedBox(width: 200, child: InputDecorator(decoration: InputDecoration(labelText: l.settingsCompanyCode), child: Text(widget.tenant.code, textDirection: TextDirection.ltr))),
          SizedBox(
            width: 240,
            child: DropdownButtonFormField<String>(
              initialValue: timezones.contains(_tz) ? _tz : null,
              decoration: InputDecoration(labelText: l.settingsCompanyTimezone),
              items: [for (final z in timezones) DropdownMenuItem(value: z, child: Text(z, textDirection: TextDirection.ltr))],
              onChanged: canEdit ? (v) => setState(() => _tz = v ?? _tz) : null,
            ),
          ),
          SizedBox(
            width: 200,
            child: DropdownButtonFormField<String>(
              initialValue: _locale,
              decoration: InputDecoration(labelText: l.settingsCompanyLocale),
              items: const [DropdownMenuItem(value: 'ar', child: Text('العربية')), DropdownMenuItem(value: 'en', child: Text('English'))],
              onChanged: canEdit ? (v) => setState(() => _locale = v ?? _locale) : null,
            ),
          ),
        ]),
        const SizedBox(height: HrSpace.s16),
        Text(l.settingsCompanyWeekend, style: HrType.label.copyWith(color: c.textPrimary)),
        const SizedBox(height: HrSpace.s8),
        Wrap(spacing: 6, runSpacing: 6, children: [
          for (final d in const [6, 0, 1, 2, 3, 4, 5])
            FilterChip(
              label: Text(dowLabel(l, d)),
              selected: _weekend.contains(d),
              onSelected: canEdit ? (v) => setState(() => v ? _weekend.add(d) : _weekend.remove(d)) : null,
            ),
        ]),
      ]),
    );
  }
}
