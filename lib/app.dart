import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'blocs/cart/cart_cubit.dart';
import 'blocs/products/products_cubit.dart';
import 'router/app_router.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';

/// Корневой виджет: здесь создаётся глобальное состояние.
class NarxozStoreApp extends StatelessWidget {
  const NarxozStoreApp({
    super.key,
    required this.apiService,
    required this.storage,
  });

  final ApiService apiService;
  final StorageService storage;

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
        ],
        child: MaterialApp.router(
          title: 'NovaSteel',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          routerConfig: appRouter,
        ),
      ),
    );
  }
}
