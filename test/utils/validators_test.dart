import 'package:flutter_test/flutter_test.dart';
import 'package:usermaster/core/utils/validators.dart';

void main() {
  group('Validators', () {
    test('email vacío o mal escrito no es válido', () {
      expect(Validators.email(''), isNotNull);
      expect(Validators.email('correo-sin-arroba'), isNotNull);
      expect(Validators.email('jose@sena.edu.co'), isNull);
    });

    test('la contraseña necesita mínimo 6 caracteres', () {
      expect(Validators.password('123'), isNotNull);
      expect(Validators.password('123456'), isNull);
    });

    test('las contraseñas deben coincidir', () {
      expect(Validators.confirmPassword('abc123', 'abc124'),
          'Las contraseñas no coinciden');
      expect(Validators.confirmPassword('abc123', 'abc123'), isNull);
    });
  });
}
