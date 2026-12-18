import 'package:equatable/equatable.dart';

/// Данные вошедшего пользователя. Пароль здесь НЕ хранится — только токен.
class AuthSession extends Equatable {
  const AuthSession({
    required this.token,
    required this.username,
    required this.displayName,
  });

  final String token;
  final String username;
  final String displayName;

  @override
  List<Object?> get props => [token, username, displayName];
}
