import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:narxoz_store/blocs/theme/theme_cubit.dart';
import 'package:narxoz_store/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('тема сохраняется и читается после «перезапуска»', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = StorageService(await SharedPreferences.getInstance());

    expect(storage.loadThemeMode(), ThemeMode.light); // по умолчанию

    final cubit = ThemeCubit(storage, storage.loadThemeMode());
    cubit.toggle();

    expect(cubit.state, ThemeMode.dark);
    expect(storage.loadThemeMode(), ThemeMode.dark);
  });
}
