import 'package:go_router/go_router.dart';

import '../screens/cart_screen.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/not_found_screen.dart';
import '../screens/product_details_screen.dart';
import '../screens/profile_screen.dart';

/// Все маршруты приложения в одном месте.
///
/// Экран товара вложен в '/', поэтому даже при открытии по прямой ссылке
/// под ним в стеке будет каталог и кнопка «Назад» работает.
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'product/:id',
          builder: (context, state) =>
              ProductDetailsScreen(productId: state.pathParameters['id']!),
        ),
        GoRoute(
          path: 'cart',
          builder: (context, state) => const CartScreen(),
        ),
        GoRoute(
          path: 'profile',
          builder: (context, state) => const ProfileScreen(),
        ),
        GoRoute(
          path: 'login',
          builder: (context, state) => const LoginScreen(),
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => const NotFoundScreen(),
);
