import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'blocs/auth/auth_cubit.dart';
import 'blocs/cart/cart_cubit.dart';
import 'blocs/products/products_cubit.dart';
import 'blocs/theme/theme_cubit.dart';
import 'router/app_router.dart';
import 'services/api_service.dart';
import 'services/auth_service.dart';
import 'services/secure_storage_service.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';

/// Корневой виджет: здесь создаётся глобальное состояние.
class NarxozStoreApp extends StatelessWidget {
  const NarxozStoreApp({
    super.key,
    required this.apiService,
    required this.authService,
    required this.storage,
    required this.secureStorage,
    required this.initialThemeMode,
  });

  final ApiService apiService;
  final AuthService authService;
  final StorageService storage;
  final SecureStorageService secureStorage;
  final ThemeMode initialThemeMode;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: apiService,
      // Глобальный store: cubit'ы доступны на всех экранах.
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => ProductsCubit(apiService)..loadProducts(),
          ),
          BlocProvider(create: (context) => CartCubit(storage)),
          BlocProvider(
            create: (context) => ThemeCubit(storage, initialThemeMode),
          ),
          // lazy: false — проверяем сохранённый токен сразу при запуске.
          BlocProvider(
            lazy: false,
            create: (context) => AuthCubit(
              authService: authService,
              secureStorage: secureStorage,
            )..restoreSession(),
          ),
        ],
        child: const _AppView(),
      ),
    );
  }
}

class _AppView extends StatelessWidget {
  const _AppView();

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;

    return MaterialApp.router(
      title: 'NovaSteel',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerConfig: appRouter,
    );
  }
}
