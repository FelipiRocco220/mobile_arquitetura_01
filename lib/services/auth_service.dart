import '../models/user.dart';

class AuthService {
  static const Map<String, String> _validCredentials = {
    'aluno': 'aluno',
    'josé': 'josé123',
    'maria': '123maria',
  };

  Future<User> login(String username, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (_validCredentials[username] == password) {
      return User(
        id: _validCredentials.keys.toList().indexOf(username) + 1,
        username: username,
        email: '$username@escola.com',
        firstName: username,
        lastName: 'Aluno',
        token: 'token_$username',
      );
    } else {
      throw Exception('Usuário ou senha inválidos');
    }
  }
}
