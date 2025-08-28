abstract class AuthState {}

/// Estado inicial: antes de qualquer ação
class AuthInitial extends AuthState {}

/// Estado de carregamento:processando login/registro
class AuthLoading extends AuthState {}

/// Estado autenticado: usuário logado
class AuthAuthenticated extends AuthState {
  final String userName;

  AuthAuthenticated({required this.userName});
}

/// Estado não autenticado: usuário deslogado
class AuthUnauthenticated extends AuthState {}

/// Estado de erro: falha na autenticação
class AuthError extends AuthState {
  final String message;

  AuthError({required this.message});
}
