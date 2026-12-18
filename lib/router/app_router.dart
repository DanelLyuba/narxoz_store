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
///
/// Deep link: narxoz://store/product/5 → экран товара с id = 5.
final appRouter = GoRouter(
  initialLocation: '/',
  redirect: (context, state) => normalizeDeepLink(state.uri.path),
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

/// Android передаёт в Flutter только путь ссылки: '/product/5'.
/// Но если хост попал в путь ('/store/product/5'), убираем префикс '/store'.
/// Возвращает null, если адрес менять не нужно.
String? normalizeDeepLink(String path) {
  if (path == '/store') return '/';
  if (path.startsWith('/store/')) return path.substring('/store'.length);
  return null;
}
