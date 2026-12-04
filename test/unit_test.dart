import 'package:flutter_test/flutter_test.dart';
import 'package:kuis_mola2/helper.dart';

void main() {
  group('formatSalam', () {
    test('menghasilkan sapaan untuk nama normal', () {
      expect(formatSalam('Fiki'), 'Halo, Fiki');
    });

    test('melempar ArgumentError jika nama kosong', () {
      expect(() => formatSalam(''), throwsArgumentError);
    });
  });
}
