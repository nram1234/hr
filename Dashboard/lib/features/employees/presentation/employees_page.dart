import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/presentation/session_provider.dart';
import '../data/employees_repository.dart';
import 'employee_actions.dart';

/// الموظفين — Employees table (design: Employees.dc.html). Server-side paging/sort/search; state in the URL.
class EmployeesPage extends ConsumerWidget {
  const EmployeesPage({super.key, required this.query});
  final EmployeeQuery query;

  void _go(BuildContext context, EmployeeQuery q) =>
      context.go(Uri(path: Routes.employees, queryParameters: q.toUri().isEmpty ? null : q.toUri()).toString());

  static const _sortColumns = {0: 'full_name_ar', 3: 'work_type'};

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final page = ref.watch(employeePageProvider(query));
    final departments = ref.watch(departmentsProvider).value ?? const <Department>[];
    final branches = ref.watch(branchesProvider).value ?? const <Branch>[];
    final shifts = {for (final s in ref.watch(shiftsProvider).value ?? const <Shift>[]) s.id: s};
    final deptById = {for (final d in departments) d.id: d};
    final directory = ref.watch(directoryByIdProvider);
    final readOnly = ref.watch(sessionProvider)?.readOnly ?? true;
    final total = page.value?.total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HrPageHeader(
          title: l.employeesTitle,
          subtitle: total == null
              ? null
              : l.employeesSubtitle(Fmt.number(total, lang), Fmt.number(branches.length, lang), Fmt.number(departments.length, lang)),
          actions: readOnly
              ? const []
              : [
                  HrControlButton(label: l.employeesImport, icon: Icons.upload_file_outlined, onPressed: () => openImport(context)),
                  HrControlButton(label: l.employeesInvite, icon: Icons.mail_outline, onPressed: () => openInvite(context, ref)),
                  HrPrimaryButton(label: l.employeesAdd, icon: Icons.person_add_alt, onPressed: () => openEmployeeForm(context)),
                ],
        ),
        const SizedBox(height: HrSpace.s20),
        HrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: HrSpace.s8,
                runSpacing: HrSpace.s8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  HrSearchField(
                    key: ValueKey('search-${query.q}'),
                    hint: l.employeesSearchHint,
                    initial: query.q,
                    width: 300,
                    onChanged: (v) => _go(context, query.copyWith(q: v, page: 0)),
                  ),
                  HrSegmented<WorkType?>(
                    items: [(null, l.commonAll), for (final t in WorkType.values) (t, t.label(l))],
                    value: query.type,
                    onChanged: (t) => _go(context, query.copyWith(type: () => t, page: 0)),
                  ),
                  HrFilterDropdown<String>(
                    allLabel: l.commonAllDepartments,
                    items: [for (final d in departments) (d.id, pickName(lang, d.nameAr, d.nameEn))],
                    value: query.departmentId,
                    onChanged: (v) => _go(context, query.copyWith(departmentId: () => v, page: 0)),
                  ),
                  HrFilterDropdown<String>(
                    allLabel: l.commonAllBranches,
                    items: [for (final b in branches) (b.id, pickName(lang, b.nameAr, b.nameEn))],
                    value: query.branchId,
                    onChanged: (v) => _go(context, query.copyWith(branchId: () => v, page: 0)),
                  ),
                  if (query.devicePending)
                    InputChip(
                      label: Text(l.employeesDevicePending),
                      onDeleted: () => _go(context, query.copyWith(devicePending: false, page: 0)),
                    ),
                ],
              ),
              const SizedBox(height: HrSpace.s16),
              HrAsync(
                value: page,
                onRetry: () => ref.invalidate(employeePageProvider(query)),
                data: (p) => p.rows.isEmpty
                    ? HrEmpty(message: l.employeesEmpty, icon: Icons.person_search_outlined)
                    : HrDataTable(
                        minWidth: 1040,
                        sortColumn: _sortColumns.entries.where((e) => e.value == query.sort).map((e) => e.key).firstOrNull,
                        sortAscending: query.ascending,
                        onSort: (col, asc) {
                          final key = _sortColumns[col];
                          if (key != null) _go(context, query.copyWith(sort: key, ascending: asc, page: 0));
                        },
                        onRowTap: (i) => context.go(Routes.employee(p.rows[i].employee.id)),
                        columns: [
                          HrColumn(l.employeesColEmployee, size: ColumnSize.L, sortable: true),
                          HrColumn(l.employeesColDepartment),
                          HrColumn(l.employeesColManager),
                          HrColumn(l.employeesColType, size: ColumnSize.S, sortable: true),
                          HrColumn(l.employeesColShift),
                          HrColumn(l.employeesColToday),
                          HrColumn(l.employeesColDevice),
                        ],
                        rows: [
                          for (final r in p.rows)
                            [
                              _NameCell(row: r),
                              Text(deptById[r.employee.departmentId] == null ? '—' : pickName(lang, deptById[r.employee.departmentId]!.nameAr, deptById[r.employee.departmentId]!.nameEn)),
                              Text(directory[r.employee.managerId]?.name(lang) ?? '—'),
                              Text(r.employee.workType.label(l)),
                              Text(shifts[r.employee.shiftId] == null ? '—' : pickName(lang, shifts[r.employee.shiftId]!.nameAr, shifts[r.employee.shiftId]!.nameEn)),
                              r.employee.status == EmployeeStatus.invited
                                  ? HrStatusChip(label: l.employeesInvited, tone: HrTone.brand)
                                  : r.today.chip(l),
                              _DeviceCell(row: r, color: c),
                            ],
                        ],
                      ),
              ),
              const SizedBox(height: HrSpace.s12),
              if (total != null && total > 0)
                HrPager(
                  page: query.page,
                  pageSize: query.size,
                  total: total,
                  onPage: (p) => _go(context, query.copyWith(page: p)),
                  onPageSize: (s) => _go(context, query.copyWith(size: s, page: 0)),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NameCell extends StatelessWidget {
  const _NameCell({required this.row});
  final EmployeeRow row;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final e = row.employee;
    final name = pickName(context.lang, e.fullNameAr, e.fullNameEn);
    return Row(children: [
      HrAvatar(name: e.fullNameAr),
      const SizedBox(width: 10),
      Flexible(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(name, style: HrType.label.copyWith(color: c.textPrimary), overflow: TextOverflow.ellipsis),
          Text(e.email ?? e.phone ?? '', style: HrType.caption.copyWith(color: c.textSecondary), overflow: TextOverflow.ellipsis, textDirection: TextDirection.ltr),
        ]),
      ),
    ]);
  }
}

class _DeviceCell extends StatelessWidget {
  const _DeviceCell({required this.row, required this.color});
  final EmployeeRow row;
  final HrColors color;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (text, fg) = row.mockToday
        ? (l.employeesDeviceMock, color.absentText)
        : row.pendingDevice
            ? (l.employeesDevicePending, color.delayText)
            : (row.device?.model ?? l.employeesDeviceNone, color.textSecondary);
    return Text(text, style: HrType.bodySmall.copyWith(color: fg), overflow: TextOverflow.ellipsis);
  }
}
