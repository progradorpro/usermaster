part of 'auth_bloc.dart';

/// Acciones que la interfaz le pide al AuthBloc.
sealed class AuthEvent {
  const AuthEvent();
}

final class LoginRequested extends AuthEvent {
  final String email;
  final String password;

  const LoginRequested({required this.email, required this.password});
}

final class RegisterRequested extends AuthEvent {
  final String fullName;
  final String email;
  final String password;

  const RegisterRequested({
    required this.fullName,
    required this.email,
    required this.password,
  });
}

final class PasswordResetRequested extends AuthEvent {
  final String email;

  const PasswordResetRequested(this.email);
}

final class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}
