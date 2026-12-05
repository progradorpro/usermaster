import '../../core/constants/app_durations.dart';
import '../../domain/exceptions/auth_exception.dart';
import '../models/user_model.dart';

/// Fuente de datos SIMULADA: guarda los usuarios en memoria y usa
/// Future.delayed para imitar el tiempo de respuesta de un servidor.
class AuthLocalDataSource {
  final Duration loginDelay;
  final Duration requestDelay;

  AuthLocalDataSource({
    this.loginDelay = AppDurations.login,
    this.requestDelay = AppDurations.fakeRequest,
  });

  /// Usuarios registrados durante la sesión (correo -> datos).
  final Map<String, Map<String, String>> _users = {};

  Future<UserModel> login(String email, String password) async {
    await Future.delayed(loginDelay);

    final saved = _users[email];
    if (saved != null && saved['password'] != password) {
      throw const AuthException('Contraseña incorrecta');
    }

    // Si el usuario no se registró antes, se crea uno de prueba con su correo.
    final fullName = saved?['full_name'] ?? 'Usuario';
    return UserModel(id: email.hashCode.toString(), fullName: fullName, email: email);
  }

  Future<void> register(String fullName, String email, String password) async {
    await Future.delayed(requestDelay);
    if (_users.containsKey(email)) {
      throw const AuthException('Ya existe una cuenta con ese correo');
    }
    _users[email] = {'full_name': fullName, 'password': password};
  }

  Future<void> sendPasswordReset(String email) async {
    await Future.delayed(requestDelay);
  }

  Future<void> logout() async {}
}
