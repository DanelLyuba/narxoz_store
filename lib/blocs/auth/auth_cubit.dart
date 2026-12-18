import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/auth_session.dart';
import '../../services/api_service.dart';
import '../../services/auth_service.dart';
import '../../services/secure_storage_service.dart';

part 'auth_state.dart';

/// Вход/выход. Токен сохраняется в зашифрованное хранилище.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.authService, required this.secureStorage})
      : super(const AuthUnknown());

  final AuthService authService;
  final SecureStorageService secureStorage;

  /// При запуске: если токен уже есть в Keystore — пользователь вошёл.
  Future<void> restoreSession() async {
    try {
      final session = await secureStorage.readSession();
      if (isClosed) return;
      emit(session == null ? const AuthLoggedOut() : AuthLoggedIn(session));
    } catch (_) {
      if (isClosed) return;
      emit(const AuthLoggedOut());
    }
  }

  Future<void> login(String username, String password) async {
    emit(const AuthLoading());
    try {
      final session = await authService.login(username.trim(), password);
      await secureStorage.saveSession(session);
      if (isClosed) return;
      emit(AuthLoggedIn(session));
    } on ApiException catch (e) {
      if (isClosed) return;
      emit(AuthLoggedOut(error: e.message));
    } catch (_) {
      if (isClosed) return;
      emit(const AuthLoggedOut(error: 'Не удалось войти.'));
    }
  }

  Future<void> logout() async {
    await secureStorage.clear();
    if (isClosed) return;
    emit(const AuthLoggedOut());
  }
}
