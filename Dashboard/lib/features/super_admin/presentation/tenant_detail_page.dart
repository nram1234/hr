import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/sa_repository.dart';
import 'tenants_page.dart' show countryName;

/// Tenant detail for the Super Admin: usage, counts, subscription, support grants — never employee data.
class TenantDetailPage extends ConsumerWidget {
  const TenantDetailPage({super.key, required this.tenantId});
  final String tenantId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final detail = ref.watch(saTenantDetailProvider(tenantId));
    return HrAsync(
      value: detail,
      onRetry: () => ref.invalidate(saTenantDetailProvider(tenantId)),
      data: (d) {
        final t = d.tenant;
        final status = TenantStatus.values.where((s) => statusWire(s) == t['status']).firstOrNull ?? TenantStatus.active;
        final sub = d.subscription;
        String n(int v) => Fmt.number(v, lang);
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            TextButton(onPressed: () => context.go(Routes.saTenants), child: Text(l.navTenants)),
            Text('/ ${pickName(lang, t['name'] as String, t['name_en'] as String?)}', style: HrType.bodySmall.copyWith(color: c.textSecondary)),
          ]),
          HrPageHeader(
            title: pickName(lang, t['name'] as String, t['name_en'] as String?),
            subtitle: '${t['code']} · ${countryName(l, t['country'] as String)} · ${t['timezone']}',
            actions: [
              HrStatusChip(label: status.label(l), tone: status.tone),
              HrControlButton(
                label: l.saDetailChangePlan,
                icon: Icons.swap_vert,
                onPressed: () => showDialog<void>(context: context, builder: (_) => _ChangePlanDialog(tenantId: tenantId, currentPlan: d.plan?['code'] as String?, seats: (sub?['seats'] as num?)?.toInt() ?? 20)),
              ),
              if (status == TenantStatus.suspended || status == TenantStatus.cancelled)
                HrPrimaryButton(label: l.saDetailActivate, onPressed: () => _setStatus(context, ref, TenantStatus.active))
              else
                HrControlButton(label: l.saDetailSuspend, icon: Icons.pause_circle_outline, onPressed: () => _setStatus(context, ref, TenantStatus.suspended)),
            ],
          ),
          const SizedBox(height: HrSpace.s20),
          Wrap(spacing: HrSpace.s12, runSpacing: HrSpace.s12, children: [
            for (final (label, value) in [
              (l.saColEmployees, l.saCountsEmployees(n(d.counts.employees))),
              (l.saDetailSeats, n((sub?['seats'] as num?)?.toInt() ?? 0)),
              (l.settingsTabSites, l.saCountsSites(n(d.counts.sites))),
              (l.attendanceTitle, l.saCountsCheckins(n(d.counts.checkIns7d))),
            ])
              SizedBox(width: 220, child: HrKpiTile(label: label, value: value)),
          ]),
          const SizedBox(height: HrSpace.s20),
          LayoutBuilder(builder: (context, box) {
            final usage = HrCard(
              title: l.saDetailUsage,
              child: d.usage.isEmpty
                  ? const HrEmpty()
                  : SizedBox(
                      height: 200,
                      child: LineChart(LineChartData(
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        titlesData: const FlTitlesData(topTitles: AxisTitles(), rightTitles: AxisTitles(), bottomTitles: AxisTitles()),
                        lineBarsData: [
                          LineChartBarData(
                            spots: [for (var i = 0; i < d.usage.length; i++) FlSpot(i.toDouble(), d.usage[i].employees.toDouble())],
                            color: c.primary,
                            barWidth: 3,
                            dotData: const FlDotData(show: false),
                            belowBarData: BarAreaData(show: true, color: c.primary.withValues(alpha: 0.12)),
                          ),
                        ],
                      )),
                    ),
            );
            final grants = HrCard(
              title: l.saDetailGrants,
              child: d.supportGrants.isEmpty
                  ? Text(l.saDetailNoGrants, style: HrType.bodySmall.copyWith(color: c.textSecondary))
                  : Column(children: [
                      for (final g in d.supportGrants)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(g.reason, style: HrType.label),
                          subtitle: Text('${g.scope.join(', ')} · ${Fmt.shortDate(g.expiresAt, lang)}', style: HrType.caption),
                          trailing: HrStatusChip(label: g.active ? l.saStatusActive : l.statusCancelled, tone: g.active ? HrTone.ok : HrTone.neutral),
                        ),
                    ]),
            );
            if (box.maxWidth < 900) return Column(children: [usage, const SizedBox(height: HrSpace.s20), grants]);
            return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(flex: 2, child: usage), const SizedBox(width: HrSpace.s20), Expanded(child: grants)]);
          }),
        ]);
      },
    );
  }

  Future<void> _setStatus(BuildContext context, WidgetRef ref, TenantStatus s) async {
    final l = context.l10n;
    final note = await showHrConfirm(
      context,
      title: s == TenantStatus.suspended ? l.saDetailSuspend : l.saDetailActivate,
      confirmLabel: s == TenantStatus.suspended ? l.saDetailSuspend : l.saDetailActivate,
      destructive: s == TenantStatus.suspended,
      withNote: true,
      noteLabel: l.commonReason,
      noteRequired: s == TenantStatus.suspended,
    );
    if (note == null) return;
    try {
      await ref.read(saActionsProvider).setStatus(tenantId, s, reason: note);
    } catch (_) {
      if (context.mounted) showHrSnack(context, l.commonErrorBody, error: true);
    }
  }
}

class _ChangePlanDialog extends ConsumerStatefulWidget {
  const _ChangePlanDialog({required this.tenantId, this.currentPlan, required this.seats});
  final String tenantId;
  final String? currentPlan;
  final int seats;
  @override
  ConsumerState<_ChangePlanDialog> createState() => _ChangePlanDialogState();
}

class _ChangePlanDialogState extends ConsumerState<_ChangePlanDialog> {
  late String? _plan = widget.currentPlan;
  late final _seats = TextEditingController(text: '${widget.seats}');
  String? _error;

  @override
  void dispose() {
    _seats.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lang = context.lang;
    final plans = ref.watch(plansProvider).value ?? const <Plan>[];
    return AlertDialog(
      title: Text(l.saDetailChangePlan),
      content: SizedBox(
        width: 380,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          DropdownButtonFormField<String>(
            initialValue: _plan,
            decoration: InputDecoration(labelText: l.saColPlan),
            items: [
              for (final p in plans.where((p) => p.active))
                DropdownMenuItem(value: p.code, child: Text('${pickName(lang, p.nameAr, p.nameEn)}${p.maxEmployees == null ? '' : ' · ≤ ${Fmt.number(p.maxEmployees!, lang)}'}')),
            ],
            onChanged: (v) => setState(() => _plan = v),
          ),
          const SizedBox(height: HrSpace.s12),
          TextField(controller: _seats, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.saDetailSeats, errorText: _error)),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.commonCancel)),
        FilledButton(
          onPressed: _plan == null
              ? null
              : () async {
                  final seats = int.tryParse(_seats.text.trim());
                  if (seats == null || seats < 1) return setState(() => _error = l.importErrInvalid);
                  try {
                    await ref.read(saActionsProvider).changePlan(widget.tenantId, _plan!, seats);
                    if (context.mounted) Navigator.pop(context);
                  } catch (_) {
                    setState(() => _error = l.importErrInvalid);
                  }
                },
          child: Text(l.commonSave),
        ),
      ],
    );
  }
}
