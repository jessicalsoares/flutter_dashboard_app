abstract class AuthEvent {}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;

  LoginRequested({required this.email, required this.password});
}

/// Evento de login com email e senha
class RegisterRequested extends AuthEvent {
  final String name;
  final String email;
  final String password;

  /// Evento de registro de novo usuário
  RegisterRequested({
    required this.name,
    required this.email,
    required this.password,
  });
}

/// Evento de logout
class LogoutRequested extends AuthEvent {}
