part of 'auth_bloc.dart';

/// Estados posibles de la autenticación.
sealed class AuthState {
  const AuthState();
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

/// Hay una petición en curso (se muestra el indicador circular).
final class AuthLoading extends AuthState {
  const AuthLoading();
}

final class AuthAuthenticated extends AuthState {
  final User user;

  const AuthAuthenticated(this.user);
}

final class AuthRegistered extends AuthState {
  final String email;

  const AuthRegistered(this.email);
}

final class AuthPasswordResetSent extends AuthState {
  final String email;

  const AuthPasswordResetSent(this.email);
}

final class AuthLoggedOut extends AuthState {
  const AuthLoggedOut();
}

final class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);
}
