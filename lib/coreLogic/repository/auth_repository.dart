import 'auth_exceptions.dart';

/// Repositório responsável por gerenciar usuários em memória
class AuthRepository {
  final Map<String, Map<String, String>> _users = {};

  /// Realiza login do usuário
  /// Retorna o nome se os dados forem válidos
  /// Usa IncorrectPasswordException e EmailNotFoundException se necessários
  Future<String> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (_users.containsKey(email)) {
      final user = _users[email]!;
      if (user['password'] == password) {
        return user['name']!;
      } else {
        throw IncorrectPasswordException();
      }
    } else {
      throw EmailNotFoundException();
    }
  }

  /// Registra novo usuário
  /// Usa EmailAlreadyRegisteredException se o email for existente
  Future<String> register(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (_users.containsKey(email)) {
      throw EmailAlreadyRegisteredException();
    }

    _users[email] = {"name": name, "password": password};

    return name;
  }
}
