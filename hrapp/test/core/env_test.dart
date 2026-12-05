import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/app/app.dart';
import 'package:hrapp/core/env/env.dart';

String _jwt(Map<String, Object> payload) {
  String enc(Object o) => base64Url.encode(utf8.encode(jsonEncode(o))).replaceAll('=', '');
  return '${enc({'alg': 'HS256'})}.${enc(payload)}.sig';
}

void main() {
  const url = 'https://abc.supabase.co';

  test('valid publishable config has no problems', () {
    expect(Env.validate(url: url, key: 'sb_publishable_x'), isEmpty);
    expect(Env.validate(url: url, key: _jwt({'role': 'anon'})), isEmpty);
  });

  test('missing values are reported', () {
    expect(Env.validate(url: '', key: ''), hasLength(2));
    expect(Env.validate(url: 'not a url', key: 'k').single, contains('SUPABASE_URL'));
  });

  test('secret and service-role keys are refused', () {
    expect(Env.validate(url: url, key: 'sb_secret_x').single, contains('publishable'));
    expect(Env.validate(url: url, key: _jwt({'role': 'service_role'})).single, contains('publishable'));
  });

  testWidgets('missing env shows a clear message instead of the app', (tester) async {
    await tester.pumpWidget(const MissingEnvApp(problems: ['SUPABASE_URL is missing.']));
    expect(find.textContaining('SUPABASE_URL is missing.'), findsOneWidget);
    expect(find.textContaining('--dart-define-from-file=env/dev.json'), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
