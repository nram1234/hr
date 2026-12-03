import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/data/reference_data.dart';
import '../../../core/export/xlsx.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../attendance/data/attendance_admin.dart';
import '../../attendance/presentation/attendance_tabs.dart' show MonthSwitcher;
import '../../leaves/data/leaves_repository.dart';
import '../data/reports.dart';

enum ReportKind { monthlyAttendance, lateAbsence, overtime, leaveBalances, projectHours, evaluations, turnover }

extension on ReportKind {
  bool get available => const {ReportKind.monthlyAttendance, ReportKind.lateAbsence, ReportKind.leaveBalances}.contains(this);
  String key() => switch (this) {
        ReportKind.monthlyAttendance => 'monthly_attendance',
        ReportKind.lateAbsence => 'late_absence',
        ReportKind.overtime => 'overtime',
        ReportKind.leaveBalances => 'leave_balances',
        ReportKind.projectHours => 'project_hours',
        ReportKind.evaluations => 'evaluations',
        ReportKind.turnover => 'turnover',
      };
  (String, String) text(AppLocalizations l) => switch (this) {
        ReportKind.monthlyAttendance => (l.reportsMonthlyAttendance, l.reportsMonthlyAttendanceDesc),
        ReportKind.lateAbsence => (l.reportsLateAbsence, l.reportsLateAbsenceDesc),
        ReportKind.overtime => (l.reportsOvertime, l.reportsOvertimeDesc),
        ReportKind.leaveBalances => (l.reportsLeaveBalances, l.reportsLeaveBalancesDesc),
        ReportKind.projectHours => (l.reportsProjectHours, l.reportsProjectHoursDesc),
        ReportKind.evaluations => (l.reportsEvaluations, l.reportsEvaluationsDesc),
        ReportKind.turnover => (l.reportsTurnover, l.reportsTurnoverDesc),
      };
}

/// التقارير (design: Reports.dc.html). ?report=&month=YYYY-MM&dept=&type=
class ReportsPage extends ConsumerWidget {
  const ReportsPage({super.key, required this.params});
  final Map<String, String> params;

  ReportKind get kind => ReportKind.values.where((k) => k.key() == params['report'] && k.available).firstOrNull ?? ReportKind.lateAbsence;
  DateTime get month {
    final m = DateTime.tryParse('${params['month'] ?? ''}-01');
    final now = DateTime.now();
    return m ?? DateTime(now.year, now.month);
  }

  WorkType? get type => WorkType.values.where((t) => t.name == params['type']).firstOrNull;

  void _go(BuildContext context, {ReportKind? report, DateTime? m, String? Function()? dept, WorkType? Function()? t}) {
    final mm = m ?? month;
    final q = {
      'report': (report ?? kind).key(),
      'month': '${mm.year}-${mm.month.toString().padLeft(2, '0')}',
      'dept': ?(dept != null ? dept() : params['dept']),
      'type': ?(t != null ? t() : type)?.name,
    };
    context.go(Uri(path: Routes.reports, queryParameters: q).toString());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final departments = ref.watch(departmentsProvider).value ?? const <Department>[];
    final catalog = HrCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final k in ReportKind.values)
          Semantics(
            selected: k == kind,
            button: k.available,
            child: InkWell(
              borderRadius: BorderRadius.circular(HrRadius.webControl),
              onTap: k.available ? () => _go(context, report: k) : null,
              child: Container(
                margin: const EdgeInsets.only(bottom: HrSpace.s4),
                padding: const EdgeInsets.all(HrSpace.s12),
                decoration: BoxDecoration(color: k == kind ? c.tint : Colors.transparent, borderRadius: BorderRadius.circular(HrRadius.webControl)),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(k.text(l).$1, style: HrType.label.copyWith(color: k.available ? (k == kind ? c.primary : c.textPrimary) : c.textTertiary)),
                      Text(k.text(l).$2, style: HrType.caption.copyWith(color: c.textSecondary)),
                    ]),
                  ),
                  if (!k.available) Text(l.navComingSoon, style: HrType.overline.copyWith(color: c.textTertiary)),
                ]),
              ),
            ),
          ),
      ]),
    );
    final preview = switch (kind) {
      ReportKind.monthlyAttendance => MonthlyAttendanceReport(month: month, departmentId: params['dept'], type: type),
      ReportKind.leaveBalances => LeaveBalancesReport(year: month.year, departmentId: params['dept'], type: type),
      _ => LateAbsenceReport(month: month, departmentId: params['dept'], type: type),
    };
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      HrPageHeader(
        title: l.reportsTitle,
        subtitle: l.reportsSubtitle,
        actions: [
          MonthSwitcher(month: month, onChanged: (m) => _go(context, m: m)),
          HrFilterDropdown<String>(
            allLabel: l.commonAllDepartments,
            items: [for (final d in departments) (d.id, pickName(lang, d.nameAr, d.nameEn))],
            value: params['dept'],
            onChanged: (v) => _go(context, dept: () => v),
          ),
          HrFilterDropdown<WorkType>(
            allLabel: l.commonAllTypes,
            items: [for (final t in WorkType.values) (t, t.label(l))],
            value: type,
            onChanged: (v) => _go(context, t: () => v),
          ),
        ],
      ),
      const SizedBox(height: HrSpace.s20),
      LayoutBuilder(builder: (context, box) {
        if (box.maxWidth < 1000) return Column(children: [catalog, const SizedBox(height: HrSpace.s20), preview]);
        return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(width: 300, child: catalog),
          const SizedBox(width: HrSpace.s20),
          Expanded(child: preview),
        ]);
      }),
    ]);
  }
}

String deptName(String lang, AppLocalizations l, Map<String, Department> depts, String? id) =>
    depts[id] == null ? l.reportsNoDepartment : pickName(lang, depts[id]!.nameAr, depts[id]!.nameEn);

/// التأخير والغياب حسب القسم — two bars per department + table + key insight.
class LateAbsenceReport extends ConsumerWidget {
  const LateAbsenceReport({super.key, required this.month, this.departmentId, this.type});
  final DateTime month;
  final String? departmentId;
  final WorkType? type;

  static List<List<Object?>> sheet(AppLocalizations l, String lang, List<DeptLateness> rows, Map<String, Department> depts) => [
        [l.reportsColDepartment, l.reportsLateMinutesPerEmployee, l.reportsColLateDays, l.reportsAbsenceDays],
        for (final r in rows) [deptName(lang, l, depts, r.departmentId), double.parse(r.lateMinutesPerEmployee.toStringAsFixed(1)), r.lateDays, r.absentDays],
      ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final data = ref.watch(monthlySummaryProvider(month));
    final people = ref.watch(directoryByIdProvider);
    final depts = {for (final d in ref.watch(departmentsProvider).value ?? const <Department>[]) d.id: d};
    return HrCard(
      title: '${l.reportsLateAbsence} · ${Fmt.month(month, lang)}',
      trailing: HrPrimaryButton(
        label: l.commonExportExcel,
        icon: Icons.download_outlined,
        onPressed: data.value == null
            ? null
            : () => buildXlsx({l.reportsLateAbsence: sheet(l, lang, latenessByDepartment(filterRows(data.value!, people, departmentId: departmentId, type: type), people), depts)},
                rtl: lang == 'ar', downloadName: 'lateness-${Fmt.dateIso(month).substring(0, 7)}.xlsx'),
      ),
      child: HrAsync(
        value: data,
        onRetry: () => ref.invalidate(monthlySummaryProvider(month)),
        data: (all) {
          final rows = latenessByDepartment(filterRows(all, people, departmentId: departmentId, type: type), people);
          if (rows.isEmpty) return const HrEmpty();
          final maxY = rows.map((r) => r.lateMinutesPerEmployee > r.absentDays ? r.lateMinutesPerEmployee : r.absentDays.toDouble()).reduce((a, b) => a > b ? a : b);
          final top = rows.first;
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Wrap(spacing: HrSpace.s16, children: [
              _legend(c.delay, l.reportsLateMinutesPerEmployee, c),
              _legend(c.absent, l.reportsAbsenceDays, c),
            ]),
            const SizedBox(height: HrSpace.s12),
            ExcludeSemantics(
              child: SizedBox(
                height: 220,
                child: BarChart(BarChartData(
                  maxY: maxY == 0 ? 1 : maxY * 1.15,
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(),
                    rightTitles: const AxisTitles(),
                    topTitles: const AxisTitles(),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        getTitlesWidget: (v, meta) => SideTitleWidget(
                          meta: meta,
                          child: Text(deptName(lang, l, depts, rows[v.toInt()].departmentId), style: HrType.overline.copyWith(color: c.textSecondary)),
                        ),
                      ),
                    ),
                  ),
                  barGroups: [
                    for (var i = 0; i < rows.length; i++)
                      BarChartGroupData(x: i, barsSpace: 4, barRods: [
                        BarChartRodData(toY: rows[i].lateMinutesPerEmployee, color: c.delay, width: 14, borderRadius: BorderRadius.circular(4)),
                        BarChartRodData(toY: rows[i].absentDays.toDouble(), color: c.absent, width: 14, borderRadius: BorderRadius.circular(4)),
                      ]),
                  ],
                )),
              ),
            ),
            const SizedBox(height: HrSpace.s12),
            Container(
              padding: const EdgeInsets.all(HrSpace.s12),
              decoration: BoxDecoration(color: c.bgApp, borderRadius: BorderRadius.circular(HrRadius.webControl)),
              child: Text.rich(TextSpan(children: [
                TextSpan(text: '${l.reportsKeyInsight} ', style: HrType.label.copyWith(color: c.textPrimary)),
                TextSpan(
                  text: l.reportsInsightLateness(deptName(lang, l, depts, top.departmentId), Fmt.number(top.lateMinutesPerEmployee.round(), lang)),
                  style: HrType.bodySmall.copyWith(color: c.textSecondary),
                ),
              ])),
            ),
            const SizedBox(height: HrSpace.s12),
            HrDataTable(
              minWidth: 640,
              columns: [
                HrColumn(l.reportsColDepartment, size: ColumnSize.L),
                HrColumn(l.reportsLateMinutesPerEmployee, numeric: true),
                HrColumn(l.reportsColLateDays, numeric: true),
                HrColumn(l.reportsAbsenceDays, numeric: true),
              ],
              rows: [
                for (final r in rows)
                  [
                    Text(deptName(lang, l, depts, r.departmentId)),
                    Text(Fmt.number(r.lateMinutesPerEmployee, lang, decimals: 1)),
                    Text(Fmt.number(r.lateDays, lang)),
                    Text(Fmt.number(r.absentDays, lang)),
                  ],
              ],
            ),
          ]);
        },
      ),
    );
  }

  Widget _legend(Color color, String label, HrColors c) => Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 6),
        Text(label, style: HrType.caption.copyWith(color: c.textSecondary)),
      ]);
}

class MonthlyAttendanceReport extends ConsumerWidget {
  const MonthlyAttendanceReport({super.key, required this.month, this.departmentId, this.type});
  final DateTime month;
  final String? departmentId;
  final WorkType? type;

  static List<List<Object?>> sheet(AppLocalizations l, String lang, List<MonthRow> rows, Map<String, DirectoryEntry> people, Map<String, Department> depts) => [
        [l.reportsColEmployee, l.reportsColDepartment, l.reportsColPresentDays, l.reportsColLateDays, l.reportsColLateMinutes, l.reportsColAbsentDays, l.reportsColLeaveDays, l.reportsColWorkedHours, l.reportsColOvertimeHours],
        for (final r in rows)
          [
            people[r.employeeId]?.name(lang) ?? r.employeeId,
            deptName(lang, l, depts, people[r.employeeId]?.departmentId),
            r.present, r.lateDays, r.lateMinutes, r.absent, r.leave,
            double.parse((r.workedMinutes / 60).toStringAsFixed(2)),
            double.parse((r.overtimeMinutes / 60).toStringAsFixed(2)),
          ],
      ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.lang;
    final data = ref.watch(monthlySummaryProvider(month));
    final people = ref.watch(directoryByIdProvider);
    final depts = {for (final d in ref.watch(departmentsProvider).value ?? const <Department>[]) d.id: d};
    List<MonthRow> rows(List<MonthRow> all) =>
        filterRows(all, people, departmentId: departmentId, type: type)..sort((a, b) => (people[a.employeeId]?.fullNameAr ?? '').compareTo(people[b.employeeId]?.fullNameAr ?? ''));
    String n(int v) => Fmt.number(v, lang);
    return HrCard(
      title: '${l.reportsMonthlyAttendance} · ${Fmt.monthYear(month, lang)}',
      trailing: HrPrimaryButton(
        label: l.commonExportExcel,
        icon: Icons.download_outlined,
        onPressed: data.value == null
            ? null
            : () => buildXlsx({l.reportsMonthlyAttendance: sheet(l, lang, rows(data.value!), people, depts)}, rtl: lang == 'ar', downloadName: 'attendance-${Fmt.dateIso(month).substring(0, 7)}.xlsx'),
      ),
      child: HrAsync(
        value: data,
        onRetry: () => ref.invalidate(monthlySummaryProvider(month)),
        data: (all) {
          final list = rows(all);
          if (list.isEmpty) return const HrEmpty();
          return HrDataTable(
            minWidth: 1000,
            columns: [
              HrColumn(l.reportsColEmployee, size: ColumnSize.L),
              HrColumn(l.reportsColDepartment),
              HrColumn(l.reportsColPresentDays, numeric: true),
              HrColumn(l.reportsColLateDays, numeric: true),
              HrColumn(l.reportsColLateMinutes, numeric: true),
              HrColumn(l.reportsColAbsentDays, numeric: true),
              HrColumn(l.reportsColLeaveDays, numeric: true),
              HrColumn(l.reportsColWorkedHours, numeric: true),
              HrColumn(l.reportsColOvertimeHours, numeric: true),
            ],
            rows: [
              for (final r in list)
                [
                  Text(people[r.employeeId]?.name(lang) ?? '—'),
                  Text(deptName(lang, l, depts, people[r.employeeId]?.departmentId)),
                  Text(n(r.present)),
                  Text(n(r.lateDays)),
                  Text(n(r.lateMinutes)),
                  Text(n(r.absent)),
                  Text(n(r.leave)),
                  Text(Fmt.hm(r.workedMinutes, lang)),
                  Text(Fmt.hm(r.overtimeMinutes, lang)),
                ],
            ],
          );
        },
      ),
    );
  }
}

class LeaveBalancesReport extends ConsumerWidget {
  const LeaveBalancesReport({super.key, required this.year, this.departmentId, this.type});
  final int year;
  final String? departmentId;
  final WorkType? type;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.lang;
    final data = ref.watch(balancesProvider(year));
    final people = ref.watch(directoryByIdProvider);
    final types = (ref.watch(leaveTypesProvider).value ?? const <LeaveType>[]).where((t) => t.tracksBalance && t.active).toList();
    String n(double v) => Fmt.number(v, lang, decimals: v == v.roundToDouble() ? 0 : 1);
    List<BalanceRow> rows(List<LeaveBalance> all) => balancesByEmployee(all)
        .where((r) => (departmentId == null || people[r.employeeId]?.departmentId == departmentId) && (type == null || people[r.employeeId]?.workType == type))
        .toList()
      ..sort((a, b) => (people[a.employeeId]?.fullNameAr ?? '').compareTo(people[b.employeeId]?.fullNameAr ?? ''));
    return HrCard(
      title: '${l.reportsLeaveBalances} · ${Fmt.digits('$year', lang)}',
      trailing: HrPrimaryButton(
        label: l.commonExportExcel,
        icon: Icons.download_outlined,
        onPressed: data.value == null
            ? null
            : () => buildXlsx({
                  l.reportsLeaveBalances: [
                    [l.reportsColEmployee, for (final t in types) ...['${pickName(lang, t.nameAr, t.nameEn)} · ${l.leavesBalanceUsed}', '${pickName(lang, t.nameAr, t.nameEn)} · ${l.leavesBalanceAvailable}']],
                    for (final r in rows(data.value!))
                      [people[r.employeeId]?.name(lang) ?? r.employeeId, for (final t in types) ...[r.byType[t.id]?.used, r.byType[t.id]?.available]],
                  ],
                }, rtl: lang == 'ar', downloadName: 'leave-balances-$year.xlsx'),
      ),
      child: HrAsync(
        value: data,
        onRetry: () => ref.invalidate(balancesProvider(year)),
        data: (all) {
          final list = rows(all);
          if (list.isEmpty) return const HrEmpty();
          return HrDataTable(
            minWidth: 300 + types.length * 160.0,
            columns: [HrColumn(l.reportsColEmployee, size: ColumnSize.L), for (final t in types) HrColumn(pickName(lang, t.nameAr, t.nameEn))],
            rows: [
              for (final r in list)
                [
                  Text(people[r.employeeId]?.name(lang) ?? '—'),
                  for (final t in types)
                    Text(r.byType[t.id] == null ? '—' : l.reportsUsedOfAvailable(n(r.byType[t.id]!.used), n(r.byType[t.id]!.available)), style: HrType.caption),
                ],
            ],
          );
        },
      ),
    );
  }
}
