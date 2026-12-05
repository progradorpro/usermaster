import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/user.dart';
import '../../../domain/exceptions/auth_exception.dart';
import '../../../domain/usecases/auth_usecases.dart';

part 'auth_event.dart';
part 'auth_state.dart';

/// BLoC que maneja inicio de sesión, registro, recuperación y cierre de sesión.
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUser _loginUser;
  final RegisterUser _registerUser;
  final SendPasswordReset _sendPasswordReset;
  final LogoutUser _logoutUser;

  User? _currentUser;

  /// Usuario con sesión iniciada (null si nadie ha iniciado sesión).
  User? get currentUser => _currentUser;

  AuthBloc(
    this._loginUser,
    this._registerUser,
    this._sendPasswordReset,
    this._logoutUser,
  ) : super(const AuthInitial()) {
    on<LoginRequested>(_onLogin);
    on<RegisterRequested>(_onRegister);
    on<PasswordResetRequested>(_onPasswordReset);
    on<LogoutRequested>(_onLogout);
  }

  Future<void> _onLogin(LoginRequested event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    try {
      _currentUser = await _loginUser(
        email: event.email,
        password: event.password,
      );
      emit(AuthAuthenticated(_currentUser!));
    } on AuthException catch (e) {
      emit(AuthError(e.message));
    }
  }

  Future<void> _onRegister(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      await _registerUser(
        fullName: event.fullName,
        email: event.email,
        password: event.password,
      );
      emit(AuthRegistered(event.email));
    } on AuthException catch (e) {
      emit(AuthError(e.message));
    }
  }

  Future<void> _onPasswordReset(
    PasswordResetRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    await _sendPasswordReset(email: event.email);
    emit(AuthPasswordResetSent(event.email));
  }

  Future<void> _onLogout(LogoutRequested event, Emitter<AuthState> emit) async {
    await _logoutUser();
    _currentUser = null;
    emit(const AuthLoggedOut());
  }
}
