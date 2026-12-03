import 'package:excel/excel.dart';

/// Import template columns: key (sent to `import_employees`) ↔ Arabic / English header.
const importColumns = <(String key, String ar, String en)>[
  ('employee_no', 'الرقم الوظيفي', 'Employee number'),
  ('full_name_ar', 'الاسم بالعربي', 'Name (Arabic)'),
  ('full_name_en', 'الاسم بالإنجليزي', 'Name (English)'),
  ('email', 'الإيميل', 'Email'),
  ('phone', 'الموبايل', 'Phone'),
  ('job_title', 'المسمى الوظيفي', 'Job title'),
  ('department', 'القسم', 'Department'),
  ('branch', 'الفرع', 'Branch'),
  ('shift', 'الوردية', 'Shift'),
  ('manager', 'المدير (إيميل أو رقم وظيفي)', 'Manager (email or employee number)'),
  ('work_type', 'نوع العمل', 'Work type'),
  ('hired_at', 'تاريخ التعيين', 'Hire date'),
];

class ParsedImport {
  const ParsedImport({required this.rows, required this.unknownHeaders});
  final List<Map<String, String>> rows;
  final List<String> unknownHeaders;
}

String _cell(CellValue? v) => switch (v) {
      null => '',
      DateCellValue(:final year, :final month, :final day) =>
        '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
      DateTimeCellValue(:final year, :final month, :final day) =>
        '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
      IntCellValue(:final value) => '$value',
      DoubleCellValue(:final value) => value == value.roundToDouble() ? value.toInt().toString() : '$value',
      _ => v.toString().trim(),
    };

/// Reads the first sheet: row 1 = headers (Arabic, English or keys), following non-empty rows = employees.
ParsedImport parseImport(List<int> bytes) {
  final book = Excel.decodeBytes(bytes);
  final sheet = book.tables.values.first;
  if (sheet.maxRows == 0) return const ParsedImport(rows: [], unknownHeaders: []);
  final headerRow = sheet.rows.first;
  final keys = <int, String>{};
  final unknown = <String>[];
  for (var i = 0; i < headerRow.length; i++) {
    final h = _cell(headerRow[i]?.value).trim();
    if (h.isEmpty) continue;
    final match = importColumns.where((c) => c.$1 == h || c.$2 == h || c.$3.toLowerCase() == h.toLowerCase()).firstOrNull;
    if (match == null) {
      unknown.add(h);
    } else {
      keys[i] = match.$1;
    }
  }
  final rows = <Map<String, String>>[];
  for (final r in sheet.rows.skip(1)) {
    final m = <String, String>{};
    keys.forEach((i, key) {
      final v = i < r.length ? _cell(r[i]?.value) : '';
      if (v.isNotEmpty) m[key] = v;
    });
    if (m.isNotEmpty) rows.add(m);
  }
  return ParsedImport(rows: rows, unknownHeaders: unknown);
}

/// Template rows: headers in the UI language + one example row.
List<List<Object?>> importTemplate({required bool arabic}) => [
      [for (final c in importColumns) arabic ? c.$2 : c.$3],
      ['E-200', 'منى خالد', 'Mona Khaled', 'mona@company.com', '+201001234567', 'مندوبة مبيعات', 'المبيعات', 'المقر · القاهرة الجديدة', 'مرن', 'tarek@company.com', 'ميداني', '2024-01-15'],
    ];
