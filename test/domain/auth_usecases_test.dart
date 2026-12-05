import 'package:flutter_test/flutter_test.dart';
import 'package:usermaster/data/datasources/auth_local_datasource.dart';
import 'package:usermaster/data/datasources/home_local_datasource.dart';
import 'package:usermaster/data/repositories/auth_repository_impl.dart';
import 'package:usermaster/data/repositories/home_repository_impl.dart';
import 'package:usermaster/domain/exceptions/auth_exception.dart';
import 'package:usermaster/domain/usecases/auth_usecases.dart';
import 'package:usermaster/domain/usecases/get_recent_items.dart';

void main() {
  late AuthRepositoryImpl repository;

  setUp(() {
    repository = AuthRepositoryImpl(
      AuthLocalDataSource(loginDelay: Duration.zero, requestDelay: Duration.zero),
    );
  });

  test('un usuario registrado inicia sesión con su nombre', () async {
    await RegisterUser(repository)(
      fullName: 'Jose Fernando Morales',
      email: 'Jose@Sena.edu.co',
      password: 'secreto1',
    );

    final user = await LoginUser(repository)(
      email: 'jose@sena.edu.co',
      password: 'secreto1',
    );

    expect(user.fullName, 'Jose Fernando Morales');
    expect(user.email, 'jose@sena.edu.co');
  });

  test('contraseña incorrecta lanza AuthException', () async {
    await RegisterUser(repository)(
      fullName: 'Ana',
      email: 'ana@sena.edu.co',
      password: 'secreto1',
    );

    expect(
      () => LoginUser(repository)(email: 'ana@sena.edu.co', password: 'otra'),
      throwsA(isA<AuthException>()),
    );
  });

  test('el Dashboard recibe al menos 5 elementos ordenados', () async {
    final items = await GetRecentItems(
      HomeRepositoryImpl(HomeLocalDataSource(delay: Duration.zero)),
    )();

    expect(items.length, greaterThanOrEqualTo(5));
    for (var i = 1; i < items.length; i++) {
      expect(items[i - 1].date.isAfter(items[i].date), isTrue);
    }
  });
}
