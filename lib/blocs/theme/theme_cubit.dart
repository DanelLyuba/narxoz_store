import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/storage_service.dart';

/// Светлая/тёмная тема. Выбор сохраняется на диск.
class ThemeCubit extends Cubit<ThemeMode> {
  /// [initialMode] уже прочитан с диска в main() до runApp(),
  /// поэтому приложение сразу стартует в нужной теме, без «мигания».
  ThemeCubit(StorageService storage, super.initialMode) : _storage = storage;

  final StorageService _storage;

  bool get isDark => state == ThemeMode.dark;

  void toggle() => setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);

  void setThemeMode(ThemeMode mode) {
    emit(mode);
    _storage.saveThemeMode(mode);
  }
}
