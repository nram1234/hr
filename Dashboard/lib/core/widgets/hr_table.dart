import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/theme.dart';

export 'package:data_table_2/data_table_2.dart' show ColumnSize;

class HrColumn {
  const HrColumn(this.label, {this.size = ColumnSize.M, this.numeric = false, this.sortable = false, this.fixedWidth});
  final String label;
  final ColumnSize size;
  final bool numeric;
  final bool sortable;
  final double? fixedWidth;
}

/// Sortable table with sticky header; scrolls horizontally inside its card on narrow screens.
class HrDataTable extends StatelessWidget {
  const HrDataTable({
    super.key,
    required this.columns,
    required this.rows,
    this.minWidth = 900,
    this.sortColumn,
    this.sortAscending = true,
    this.onSort,
    this.onRowTap,
    this.selected,
    this.onSelect,
    this.rowHeight = 56,
    this.maxHeight,
  });

  final List<HrColumn> columns;
  final List<List<Widget>> rows;
  final double minWidth;
  final int? sortColumn;
  final bool sortAscending;
  final void Function(int column, bool ascending)? onSort;
  final void Function(int row)? onRowTap;
  /// When non-null, a checkbox column is shown.
  final List<bool>? selected;
  final void Function(int row, bool value)? onSelect;
  final double rowHeight;
  final double? maxHeight;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    const headerHeight = 48.0;
    final height = headerHeight + rows.length * rowHeight + 2;
    return SizedBox(
      height: maxHeight == null ? height : height.clamp(headerHeight + rowHeight, maxHeight!),
      child: DataTable2(
        minWidth: minWidth,
        headingRowHeight: headerHeight,
        dataRowHeight: rowHeight,
        horizontalMargin: HrSpace.s12,
        columnSpacing: HrSpace.s12,
        dividerThickness: 1,
        showCheckboxColumn: selected != null,
        sortColumnIndex: sortColumn,
        sortAscending: sortAscending,
        headingTextStyle: HrType.label.copyWith(color: c.textSecondary),
        dataTextStyle: HrType.bodySmall.copyWith(color: c.textPrimary),
        headingRowColor: WidgetStatePropertyAll(c.bgApp),
        border: TableBorder(horizontalInside: BorderSide(color: c.border)),
        empty: const SizedBox.shrink(),
        columns: [
          for (var i = 0; i < columns.length; i++)
            DataColumn2(
              label: Text(columns[i].label),
              size: columns[i].size,
              numeric: columns[i].numeric,
              fixedWidth: columns[i].fixedWidth,
              onSort: columns[i].sortable && onSort != null ? (col, asc) => onSort!(col, asc) : null,
            ),
        ],
        rows: [
          for (var r = 0; r < rows.length; r++)
            DataRow2(
              selected: selected?[r] ?? false,
              color: (selected?[r] ?? false) ? WidgetStatePropertyAll(c.tint) : null,
              onSelectChanged: selected == null ? null : (v) => onSelect?.call(r, v ?? false),
              onTap: onRowTap == null ? null : () => onRowTap!(r),
              cells: [for (final cell in rows[r]) DataCell(cell)],
            ),
        ],
      ),
    );
  }
}

/// "عرض ١ – ١٠ من ١٦٨" + page size + prev/next.
class HrPager extends StatelessWidget {
  const HrPager({
    super.key,
    required this.page,
    required this.pageSize,
    required this.total,
    required this.onPage,
    required this.onPageSize,
  });

  final int page; // 0-based
  final int pageSize;
  final int total;
  final ValueChanged<int> onPage;
  final ValueChanged<int> onPageSize;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final l = context.l10n;
    final lang = context.lang;
    final from = total == 0 ? 0 : page * pageSize + 1;
    final to = ((page + 1) * pageSize).clamp(0, total);
    final pages = (total / pageSize).ceil();
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: HrSpace.s12,
      runSpacing: HrSpace.s8,
      children: [
        Text(
          l.commonShowingRange(Fmt.number(from, lang), Fmt.number(to, lang), Fmt.number(total, lang)),
          style: HrType.bodySmall.copyWith(color: c.textSecondary),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l.commonRowsPerPage, style: HrType.caption.copyWith(color: c.textSecondary)),
            const SizedBox(width: HrSpace.s8),
            DropdownButton<int>(
              value: pageSize,
              underline: const SizedBox.shrink(),
              items: [for (final s in const [25, 50, 100]) DropdownMenuItem(value: s, child: Text(Fmt.number(s, lang)))],
              onChanged: (v) => v == null ? null : onPageSize(v),
            ),
            IconButton(
              tooltip: l.commonBack,
              onPressed: page > 0 ? () => onPage(page - 1) : null,
              icon: Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_right : Icons.chevron_left),
            ),
            IconButton(
              tooltip: l.commonNext,
              onPressed: page + 1 < pages ? () => onPage(page + 1) : null,
              icon: Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left : Icons.chevron_right),
            ),
          ],
        ),
      ],
    );
  }
}

/// Avatar with initials (designs: 2 Arabic letters in a tinted circle).
class HrAvatar extends StatelessWidget {
  const HrAvatar({super.key, required this.name, this.size = 32});
  final String name;
  final double size;

  static String initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    final first = parts.first.characters.first;
    final second = parts.length > 1 ? parts[1].characters.first : '';
    return '$first$second';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: c.tint, shape: BoxShape.circle),
        child: Text(initials(name), style: HrType.caption.copyWith(color: c.primary, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
