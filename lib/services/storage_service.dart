import 'dart:convert';

import 'package:flutter/material.dart' show ThemeMode;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/cart_item.dart';

/// Локальное хранилище на диске (SharedPreferences).
/// Корзина хранится как JSON-строка через jsonEncode / jsonDecode.
class StorageService {
  StorageService(this._prefs);

  final SharedPreferences _prefs;

  static const _cartKey = 'cart_items';
  static const _themeKey = 'theme_mode';

  // ---------- Тема ----------

  ThemeMode loadThemeMode() {
    final saved = _prefs.getString(_themeKey);
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == saved,
      orElse: () => ThemeMode.light,
    );
  }

  Future<void> saveThemeMode(ThemeMode mode) =>
      _prefs.setString(_themeKey, mode.name);

  // ---------- Корзина ----------

  List<CartItem> loadCart() {
    final raw = _prefs.getString(_cartKey);
    if (raw == null) return const [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((item) => CartItem.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      // Повреждённые данные не должны ронять приложение при запуске.
      return const [];
    }
  }

  Future<void> saveCart(List<CartItem> items) {
    final json = jsonEncode(items.map((item) => item.toJson()).toList());
    return _prefs.setString(_cartKey, json);
  }
}
