import 'package:flutter_test/flutter_test.dart';
import 'package:warmup3_form/validators.dart';

void main() {
  test('validateName', () {
    expect(validateName(null), 'Name is required');
    expect(validateName('  '), 'Name is required');
    expect(validateName('A'), 'Name is too short');
    expect(validateName('Ali'), isNull);
  });

  test('validateEmail', () {
    expect(validateEmail(''), 'Email is required');
    expect(validateEmail('no-at-sign'), 'Enter a valid email');
    expect(validateEmail('a@b'), 'Enter a valid email');
    expect(validateEmail('student@kbtu.kz'), isNull);
  });
}
