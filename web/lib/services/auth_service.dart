import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class AuthService {
  static const String baseUrl = 'https://dummyjson.com';

  Future<User> login(String username, String password) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/auth/login'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({
              'username': username,
              'password': password,
              'expiresInMins': 30,
            }),
          )
          .timeout(const Duration(seconds: 10));

      final data = json.decode(response.body);

      if (response.statusCode == 200) {
        return User.fromJson(data);
      }

      throw Exception(data['message'] ?? 'Usuário ou senha inválidos');
    } catch (e) {
      final message = e.toString().replaceAll('Exception: ', '');
      throw Exception('Erro ao fazer login: $message');
    }
  }
}
