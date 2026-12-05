import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Caso de uso: iniciar sesión.
class LoginUser {
  final AuthRepository _repository;

  const LoginUser(this._repository);

  Future<User> call({required String email, required String password}) =>
      _repository.login(email: email.trim().toLowerCase(), password: password);
}

/// Caso de uso: registrar un usuario nuevo.
class RegisterUser {
  final AuthRepository _repository;

  const RegisterUser(this._repository);

  Future<void> call({
    required String fullName,
    required String email,
    required String password,
  }) =>
      _repository.register(
        fullName: fullName.trim(),
        email: email.trim().toLowerCase(),
        password: password,
      );
}

/// Caso de uso: enviar el enlace de recuperación de contraseña.
class SendPasswordReset {
  final AuthRepository _repository;

  const SendPasswordReset(this._repository);

  Future<void> call({required String email}) =>
      _repository.sendPasswordReset(email: email.trim().toLowerCase());
}

/// Caso de uso: cerrar sesión.
class LogoutUser {
  final AuthRepository _repository;

  const LogoutUser(this._repository);

  Future<void> call() => _repository.logout();
}
