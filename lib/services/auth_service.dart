import 'package:dio/dio.dart';

import '../models/auth_session.dart';
import 'api_service.dart';

/// Вход через REST API (демо-сервер DummyJSON выдаёт настоящий JWT-токен).
class AuthService {
  AuthService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: 'https://dummyjson.com',
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
              ),
            );

  /// Демо-аккаунт для защиты проекта.
  static const demoUsername = 'emilys';
  static const demoPassword = 'emilyspass';

  final Dio _dio;

  Future<AuthSession> login(String username, String password) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/login',
        data: {
          'username': username,
          'password': password,
          'expiresInMins': 60,
        },
      );
      final data = response.data ?? const {};
      final token = (data['accessToken'] ?? data['token']) as String?;
      if (token == null) {
        throw const ApiException('Сервер не вернул токен.');
      }
      final firstName = data['firstName'] as String? ?? '';
      final lastName = data['lastName'] as String? ?? '';
      return AuthSession(
        token: token,
        username: data['username'] as String? ?? username,
        displayName: '$firstName $lastName'.trim(),
      );
    } on DioException catch (e) {
      final code = e.response?.statusCode;
      if (code == 400 || code == 401) {
        throw const ApiException('Неверный логин или пароль.');
      }
      throw const ApiException('Нет связи с сервером. Попробуйте ещё раз.');
    }
  }
}
