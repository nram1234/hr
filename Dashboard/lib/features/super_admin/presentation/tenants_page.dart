import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/supabase/supabase.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../employees/data/employees_repository.dart' show InviteUnavailable;
import '../data/sa_repository.dart';

String countryName(AppLocalizations l, String code) => switch (code) {
      'EG' => l.saCountryEG,
      'SA' => l.saCountrySA,
      'AE' => l.saCountryAE,
      'KW' => l.saCountryKW,
      'QA' => l.saCountryQA,
      'BH' => l.saCountryBH,
      'OM' => l.saCountryOM,
      'JO' => l.saCountryJO,
      _ => code,
    };

/// الشركات (design: Tenants.dc.html). ?q=&status=
class TenantsPage extends ConsumerWidget {
  const TenantsPage({super.key, this.search = '', this.status});
  final String search;
  final TenantStatus? status;

  void _go(BuildContext context, {String? q, TenantStatus? Function()? st}) {
    final s = st != null ? st() : status;
    final query = {
      if ((q ?? search).isNotEmpty) 'q': q ?? search,
      'status': ?(s == null ? null : statusWire(s)),
    };
    context.go(Uri(path: Routes.saTenants, queryParameters: query.isEmpty ? null : query).toString());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final data = ref.watch(saTenantsProvider((search: search, status: status)));
    String n(int v) => Fmt.number(v, lang);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      HrPageHeader(
        title: l.saTenantsTitle,
        subtitle: l.saTenantsSubtitle,
        actions: [HrPrimaryButton(label: l.saAddTenant, icon: Icons.add_business_outlined, onPressed: () => showDialog<void>(context: context, builder: (_) => const CreateTenantDialog()))],
      ),
      const SizedBox(height: HrSpace.s20),
      HrAsync(
        value: data,
        onRetry: () => ref.invalidate(saTenantsProvider((search: search, status: status))),
        data: (d) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          LayoutBuilder(builder: (context, box) {
            final tiles = [
              HrKpiTile(label: l.saKpiActive, value: n(d.kpis.active), hint: l.saKpiActiveNew(n(d.kpis.activeNewThisMonth)), hintColor: c.presentText),
              HrKpiTile(label: l.saKpiTrial, value: n(d.kpis.trial), hint: l.saKpiTrialEnding(n(d.kpis.trialEndingThisWeek)), hintColor: c.delayText),
              HrKpiTile(label: l.saKpiEmployees, value: n(d.kpis.employeesTotal), hint: l.saKpiEmployeesHint),
              HrKpiTile(label: l.saKpiPastDue, value: n(d.kpis.pastDue), hintColor: c.delayText),
            ];
            final per = box.maxWidth < 700 ? 2 : 4;
            final w = (box.maxWidth - HrSpace.s12 * (per - 1)) / per;
            return Wrap(spacing: HrSpace.s12, runSpacing: HrSpace.s12, children: [for (final t in tiles) SizedBox(width: w, child: t)]);
          }),
          const SizedBox(height: HrSpace.s20),
          HrCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Wrap(spacing: HrSpace.s8, runSpacing: HrSpace.s8, children: [
                HrSearchField(key: ValueKey('sa-$search'), hint: l.saSearchHint, initial: search, onChanged: (q) => _go(context, q: q)),
                HrSegmented<TenantStatus?>(
                  items: [(null, l.commonAll), (TenantStatus.active, l.saStatusActive), (TenantStatus.trial, l.saStatusTrial), (TenantStatus.pastDue, l.saStatusPastDue), (TenantStatus.suspended, l.saStatusSuspended)],
                  value: status,
                  onChanged: (s) => _go(context, st: () => s),
                ),
              ]),
              const SizedBox(height: HrSpace.s16),
              if (d.rows.isEmpty)
                const HrEmpty()
              else
                HrDataTable(
                  minWidth: 980,
                  onRowTap: (i) => context.go(Routes.saTenant(d.rows[i].id)),
                  columns: [
                    HrColumn(l.saColCompany, size: ColumnSize.L),
                    HrColumn(l.saColPlan),
                    HrColumn(l.saColEmployees, size: ColumnSize.L),
                    HrColumn(l.saColStatus),
                    HrColumn(l.saColRenewal),
                    const HrColumn('', size: ColumnSize.S),
                  ],
                  rows: [
                    for (final r in d.rows)
                      () {
                        final seats = r.seats ?? 0;
                        final pct = seats == 0 ? 0.0 : (r.employeesUsed / seats).clamp(0.0, 1.0);
                        final renewal = switch (r.status) {
                          TenantStatus.trial when r.trialEndsAt != null => l.saTrialEnds(Fmt.shortDate(r.trialEndsAt!, lang)),
                          TenantStatus.suspended => l.saSuspended,
                          _ when r.currentPeriodEnd != null => Fmt.shortDate(r.currentPeriodEnd!, lang) + Fmt.digits(' ${r.currentPeriodEnd!.year}', lang),
                          _ => '—',
                        };
                        return <Widget>[
                          Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(pickName(lang, r.name, r.nameEn), style: HrType.label.copyWith(color: c.textPrimary)),
                            Text('${r.code} · ${countryName(l, r.country)}', style: HrType.caption.copyWith(color: c.textSecondary)),
                          ]),
                          Text(pickName(lang, r.planNameAr ?? '—', r.planNameEn)),
                          Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(l.saSeatsOf(n(r.employeesUsed), n(seats)), style: HrType.caption.copyWith(color: c.textPrimary)),
                            const SizedBox(height: 4),
                            Semantics(
                              value: '${(pct * 100).round()}%',
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(HrRadius.full),
                                child: LinearProgressIndicator(value: pct, minHeight: 6, color: pct >= 0.95 ? c.delay : c.primary, backgroundColor: c.bgSunken),
                              ),
                            ),
                          ]),
                          HrStatusChip(label: r.status.label(l), tone: r.status.tone),
                          Text(renewal, style: HrType.caption),
                          TextButton(onPressed: () => context.go(Routes.saTenant(r.id)), child: Text(l.saManage)),
                        ];
                      }(),
                  ],
                ),
            ]),
          ),
        ]),
      ),
    ]);
  }
}

class CreateTenantDialog extends ConsumerStatefulWidget {
  const CreateTenantDialog({super.key});
  @override
  ConsumerState<CreateTenantDialog> createState() => _CreateTenantDialogState();
}

class _CreateTenantDialogState extends ConsumerState<CreateTenantDialog> {
  final _name = TextEditingController();
  final _nameEn = TextEditingController();
  final _code = TextEditingController();
  final _adminName = TextEditingController();
  final _adminEmail = TextEditingController();
  final _trial = TextEditingController(text: '14');
  String _country = 'EG';
  String _plan = 'starter';
  String? _error;
  bool _busy = false;
  ({String tenantId, String code, String adminEmployeeId})? _created;

  static const _tz = {'EG': 'Africa/Cairo', 'SA': 'Asia/Riyadh', 'AE': 'Asia/Dubai', 'KW': 'Asia/Kuwait', 'QA': 'Asia/Qatar', 'BH': 'Asia/Bahrain', 'OM': 'Asia/Muscat', 'JO': 'Asia/Amman'};

  @override
  void dispose() {
    for (final c in [_name, _nameEn, _code, _adminName, _adminEmail, _trial]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _create() async {
    final l = context.l10n;
    final code = _code.text.trim().toUpperCase();
    if (_name.text.trim().isEmpty || !RegExp(r'^[A-Z0-9][A-Z0-9-]{1,31}$').hasMatch(code) || _adminName.text.trim().isEmpty ||
        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(_adminEmail.text.trim())) {
      setState(() => _error = l.commonRequired);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final r = await ref.read(saActionsProvider).createTenant(
            name: _name.text.trim(),
            nameEn: _nameEn.text.trim().isEmpty ? null : _nameEn.text.trim(),
            code: code,
            country: _country,
            timezone: _tz[_country]!,
            planCode: _plan,
            trialDays: int.tryParse(_trial.text.trim()) ?? 14,
            adminName: _adminName.text.trim(),
            adminEmail: _adminEmail.text.trim(),
          );
      setState(() => _created = r);
    } catch (e) {
      setState(() => _error = errorCode(e) == '23505' ? '${l.saCreateCode}: ${l.importErrDuplicate}' : l.commonErrorBody);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final plans = ref.watch(plansProvider).value ?? const <Plan>[];
    if (_created != null) {
      return AlertDialog(
        title: Text(l.saCreated(_created!.code)),
        content: Text(l.saInviteAdmin, style: HrType.body.copyWith(color: c.textSecondary)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l.commonClose)),
          HrPrimaryButton(
            label: l.saInviteAdmin,
            icon: Icons.mail_outline,
            onPressed: () async {
              try {
                await ref.read(saActionsProvider).inviteAdmin(_created!.adminEmployeeId, redirectTo: '${Uri.base.origin}${Routes.setPassword}');
                if (context.mounted) showHrSnack(context, l.employeesInviteSent(Fmt.number(1, lang)));
              } on InviteUnavailable {
                if (context.mounted) showHrSnack(context, l.employeesInviteUnavailable, error: true);
              } catch (_) {
                if (context.mounted) showHrSnack(context, l.commonErrorBody, error: true);
              }
            },
          ),
        ],
      );
    }
    return AlertDialog(
      title: Text(l.saCreateTitle),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            TextField(controller: _name, decoration: InputDecoration(labelText: l.saCreateName)),
            const SizedBox(height: HrSpace.s12),
            TextField(controller: _nameEn, decoration: InputDecoration(labelText: '${l.saCreateName} (EN)')),
            const SizedBox(height: HrSpace.s12),
            TextField(controller: _code, textCapitalization: TextCapitalization.characters, textDirection: TextDirection.ltr, decoration: InputDecoration(labelText: l.saCreateCode, hintText: 'NILE-TECH')),
            const SizedBox(height: HrSpace.s12),
            Row(children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _country,
                  decoration: InputDecoration(labelText: l.saCreateCountry),
                  items: [for (final cc in _tz.keys) DropdownMenuItem(value: cc, child: Text(countryName(l, cc)))],
                  onChanged: (v) => setState(() => _country = v ?? _country),
                ),
              ),
              const SizedBox(width: HrSpace.s12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: plans.any((p) => p.code == _plan) ? _plan : null,
                  decoration: InputDecoration(labelText: l.saColPlan),
                  items: [for (final p in plans.where((p) => p.active)) DropdownMenuItem(value: p.code, child: Text(pickName(lang, p.nameAr, p.nameEn)))],
                  onChanged: (v) => setState(() => _plan = v ?? _plan),
                ),
              ),
            ]),
            const SizedBox(height: HrSpace.s12),
            TextField(controller: _trial, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.saCreateTrialDays)),
            const SizedBox(height: HrSpace.s12),
            TextField(controller: _adminName, decoration: InputDecoration(labelText: l.saCreateAdminName)),
            const SizedBox(height: HrSpace.s12),
            TextField(controller: _adminEmail, textDirection: TextDirection.ltr, decoration: InputDecoration(labelText: l.saCreateAdminEmail)),
            if (_error != null) Padding(padding: const EdgeInsets.only(top: HrSpace.s12), child: Text(_error!, style: HrType.bodySmall.copyWith(color: c.absentText))),
          ]),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.commonCancel)),
        HrPrimaryButton(label: l.saAddTenant, busy: _busy, onPressed: _create),
      ],
    );
  }
}
