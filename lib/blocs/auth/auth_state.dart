part of 'auth_cubit.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Ещё не проверили хранилище (первые миллисекунды после запуска).
final class AuthUnknown extends AuthState {
  const AuthUnknown();
}

/// Идёт запрос на вход.
final class AuthLoading extends AuthState {
  const AuthLoading();
}

/// Не вошли. [error] — текст ошибки после неудачной попытки.
final class AuthLoggedOut extends AuthState {
  const AuthLoggedOut({this.error});

  final String? error;

  @override
  List<Object?> get props => [error];
}

final class AuthLoggedIn extends AuthState {
  const AuthLoggedIn(this.session);

  final AuthSession session;

  @override
  List<Object?> get props => [session];
}
