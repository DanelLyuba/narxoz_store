import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../models/auth_session.dart';

/// Зашифрованное хранилище: Android Keystore / iOS Keychain.
/// Токен храним здесь, а НЕ в SharedPreferences (там обычный текст).
class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ?? FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const _tokenKey = 'auth_token';
  static const _usernameKey = 'auth_username';
  static const _displayNameKey = 'auth_display_name';

  Future<void> saveSession(AuthSession session) async {
    await _storage.write(key: _tokenKey, value: session.token);
    await _storage.write(key: _usernameKey, value: session.username);
    await _storage.write(key: _displayNameKey, value: session.displayName);
  }

  Future<AuthSession?> readSession() async {
    final token = await _storage.read(key: _tokenKey);
    if (token == null) return null;
    return AuthSession(
      token: token,
      username: await _storage.read(key: _usernameKey) ?? '',
      displayName: await _storage.read(key: _displayNameKey) ?? '',
    );
  }

  Future<void> clear() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _usernameKey);
    await _storage.delete(key: _displayNameKey);
  }
}
