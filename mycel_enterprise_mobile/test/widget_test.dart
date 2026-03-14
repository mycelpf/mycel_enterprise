import 'package:flutter_test/flutter_test.dart';
import 'package:mycel_enterprise_mobile/module.dart';

void main() {
  test('module id is correct', () {
    final module = MycelEnterpriseModule();
    expect(module.moduleId, 'enterprise');
  });
}
