import 'package:dashboard/core/env/env.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('env is not configured in unit tests (no dart-define)', () {
    expect(Env.isConfigured, isFalse);
    expect(Env.missingMessage, contains('--dart-define-from-file'));
  });
}
