import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';

/// Implementación del contrato de autenticación usando la fuente simulada.
class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource _dataSource;

  const AuthRepositoryImpl(this._dataSource);

  @override
  Future<User> login({required String email, required String password}) =>
      _dataSource.login(email, password);

  @override
  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) =>
      _dataSource.register(fullName, email, password);

  @override
  Future<void> sendPasswordReset({required String email}) =>
      _dataSource.sendPasswordReset(email);

  @override
  Future<void> logout() => _dataSource.logout();
}
