import 'package:excel/excel.dart';

/// Builds an .xlsx from sheets of rows (first row = header) and triggers a browser download.
/// Returns the bytes (used by tests).
List<int>? buildXlsx(Map<String, List<List<Object?>>> sheets, {bool rtl = true, String? downloadName}) {
  final excel = Excel.createExcel();
  final defaultSheet = excel.getDefaultSheet();
  var first = true;
  for (final entry in sheets.entries) {
    final sheet = excel[entry.key];
    sheet.isRTL = rtl;
    for (final row in entry.value) {
      sheet.appendRow([
        for (final v in row)
          switch (v) {
            null => TextCellValue(''),
            final int i => IntCellValue(i),
            final double d => DoubleCellValue(d),
            _ => TextCellValue(v.toString()),
          },
      ]);
    }
    if (first && defaultSheet != null && defaultSheet != entry.key) {
      excel.delete(defaultSheet);
    }
    first = false;
  }
  return downloadName == null ? excel.encode() : excel.save(fileName: downloadName);
}
