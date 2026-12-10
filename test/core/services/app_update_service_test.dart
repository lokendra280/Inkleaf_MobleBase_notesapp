import 'package:flutter_test/flutter_test.dart';
import 'package:inkleaf/core/services/app_update_service.dart';

void main() {
  group('compareVersions', () {
    test('orders numerically, not lexically', () {
      expect(compareVersions('1.10.0', '1.9.0'), greaterThan(0));
      expect(compareVersions('1.2.3', '1.2.4'), lessThan(0));
    });

    test('treats missing parts as zero', () {
      expect(compareVersions('1.2', '1.2.0'), 0);
      expect(compareVersions('2', '1.99.99'), greaterThan(0));
    });

    test('ignores build and pre-release suffixes', () {
      expect(compareVersions('1.0.0+5', '1.0.0'), 0);
      expect(compareVersions('1.0.1-beta', '1.0.0'), greaterThan(0));
    });
  });
}
