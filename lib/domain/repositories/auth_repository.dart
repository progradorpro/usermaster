import '../entities/user.dart';

/// Contrato de autenticación. La capa de datos decide cómo se implementa.
abstract interface class AuthRepository {
  Future<User> login({required String email, required String password});

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  });

  Future<void> sendPasswordReset({required String email});

  Future<void> logout();
}
