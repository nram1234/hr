import 'package:dashboard/core/export/xlsx.dart';
import 'package:dashboard/features/employees/domain/import_parser.dart';
import 'package:dashboard/features/employees/presentation/import_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  setUpAll(setUpTestEnv);

  test('Arabic template round-trips into import rows', () {
    final bytes = buildXlsx({'الموظفين': importTemplate(arabic: true)})!;
    final parsed = parseImport(bytes);
    expect(parsed.unknownHeaders, isEmpty);
    expect(parsed.rows, hasLength(1));
    expect(parsed.rows.single['full_name_ar'], 'منى خالد');
    expect(parsed.rows.single['work_type'], 'ميداني');
    expect(parsed.rows.single['hired_at'], '2024-01-15');
  });

  test('English headers, key headers, numbers and blank rows', () {
    final bytes = buildXlsx({
      'Employees': [
        ['Name (Arabic)', 'email', 'Phone', 'Hire date', 'Favourite colour'],
        ['كريم مجدي', 'karim@x.com', 201001234567, '2023-01-08', 'blue'],
        [null, null, null, null, null],
        ['سارة', null, '+201112223334', null, null],
      ],
    })!;
    final parsed = parseImport(bytes);
    expect(parsed.unknownHeaders, ['Favourite colour']);
    expect(parsed.rows, hasLength(2));
    expect(parsed.rows.first, {'full_name_ar': 'كريم مجدي', 'email': 'karim@x.com', 'phone': '201001234567', 'hired_at': '2023-01-08'});
    expect(parsed.rows.last['phone'], '+201112223334');
  });

  testWidgets('dialog shows the three steps; import disabled before validation', (tester) async {
    await setViewSize(tester, const Size(1200, 1000));
    await tester.pumpWidget(testApp(const ImportDialog()));
    await tester.pumpAndSettle();
    expect(find.text('نزّل القالب'), findsOneWidget);
    expect(find.text('ارفع الملف'), findsOneWidget);
    expect(find.text('راجع واستورد'), findsOneWidget);
    final button = tester.widget<FilledButton>(find.ancestor(of: find.text('استيراد ٠ موظف'), matching: find.byType(FilledButton)));
    expect(button.onPressed, isNull);
  });
}
