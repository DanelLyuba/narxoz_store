import 'package:flutter_test/flutter_test.dart';
import 'package:narxoz_store/blocs/auth/auth_cubit.dart';
import 'package:narxoz_store/models/auth_session.dart';
import 'package:narxoz_store/services/api_service.dart';
import 'package:narxoz_store/services/auth_service.dart';

import 'helpers/fakes.dart';

/// Сервер входа без интернета: принимает только демо-аккаунт.
class _FakeAuthService extends AuthService {
  @override
  Future<AuthSession> login(String username, String password) async {
    if (username == 'emilys' && password == 'emilyspass') {
      return const AuthSession(
        token: 'jwt-token',
        username: 'emilys',
        displayName: 'Emily Johnson',
      );
    }
    throw const ApiException('Неверный логин или пароль.');
  }
}

void main() {
  test('успешный вход сохраняет токен в защищённое хранилище', () async {
    final secure = FakeSecureStorageService();
    final cubit = AuthCubit(
      authService: _FakeAuthService(),
      secureStorage: secure,
    );

    await cubit.login('emilys', 'emilyspass');

    expect(cubit.state, isA<AuthLoggedIn>());
    expect((await secure.readSession())?.token, 'jwt-token');
  });

  test('сессия восстанавливается после «перезапуска»', () async {
    final secure = FakeSecureStorageService();
    await AuthCubit(authService: _FakeAuthService(), secureStorage: secure)
        .login('emilys', 'emilyspass');

    final afterRestart =
        AuthCubit(authService: _FakeAuthService(), secureStorage: secure);
    await afterRestart.restoreSession();

    expect(afterRestart.state, isA<AuthLoggedIn>());
  });

  test('неверный пароль показывает ошибку', () async {
    final cubit = AuthCubit(
      authService: _FakeAuthService(),
      secureStorage: FakeSecureStorageService(),
    );

    await cubit.login('emilys', 'wrong');

    expect(cubit.state, const AuthLoggedOut(error: 'Неверный логин или пароль.'));
  });
}
