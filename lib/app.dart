import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'blocs/products/products_cubit.dart';
import 'router/app_router.dart';
import 'services/api_service.dart';
import 'theme/app_theme.dart';

/// Корневой виджет: здесь создаётся глобальное состояние.
class NarxozStoreApp extends StatelessWidget {
  const NarxozStoreApp({super.key, required this.apiService});

  final ApiService apiService;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: apiService,
      child: BlocProvider(
        create: (context) => ProductsCubit(apiService)..loadProducts(),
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
