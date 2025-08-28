/// Exceções relacionadas à autenticação
class AuthException implements Exception {
  final String message;
  AuthException(this.message);

  @override
  String toString() => message;
}

/// Senha incorreta
class IncorrectPasswordException extends AuthException {
  IncorrectPasswordException() : super('Incorrect password. Please try again.');
}

/// Email não encontrado
class EmailNotFoundException extends AuthException {
  EmailNotFoundException() : super('This email is not registered.');
}

/// Email já cadastrado
class EmailAlreadyRegisteredException extends AuthException {
  EmailAlreadyRegisteredException() : super('This email is already in use.');
}
