import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'services/api_service.dart';
import 'services/auth_service.dart';
import 'services/secure_storage_service.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  // Нужно, чтобы работать с плагинами до runApp().
  WidgetsFlutterBinding.ensureInitialized();

  // Открываем хранилище ДО запуска UI — данные готовы с первого кадра.
  final prefs = await SharedPreferences.getInstance();
  final storage = StorageService(prefs);

  // Тему читаем заранее: приложение сразу открывается в сохранённой теме.
  final initialThemeMode = storage.loadThemeMode();

  runApp(
    NarxozStoreApp(
      apiService: ApiService(),
      authService: AuthService(),
      storage: storage,
      secureStorage: SecureStorageService(),
      initialThemeMode: initialThemeMode,
    ),
  );
}
