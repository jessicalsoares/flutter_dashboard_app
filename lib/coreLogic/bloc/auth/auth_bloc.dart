import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import '../../repository/auth_repository.dart';

/// BLoC responsável pela autenticação do usuário
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  /// Inicializa os handlers de login, registro e logout
  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<LoginRequested>(_onLogin);
    on<RegisterRequested>(_onRegister);
    on<LogoutRequested>(_onLogout);
  }

  /// Login do usuário
  Future<void> _onLogin(LoginRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final userName = await authRepository.login(event.email, event.password);
      emit(AuthAuthenticated(userName: userName));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  /// Registro de novo usuário
  Future<void> _onRegister(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final userName = await authRepository.register(
        event.name,
        event.email,
        event.password,
      );
      emit(AuthAuthenticated(userName: userName));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  /// Logout do usuário
  void _onLogout(LogoutRequested event, Emitter<AuthState> emit) {
    emit(AuthUnauthenticated());
  }
}
