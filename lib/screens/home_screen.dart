import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../blocs/products/products_cubit.dart';
import '../widgets/brand_logo.dart';
import '../widgets/cart_badge.dart';
import '../widgets/catalog_filter.dart';
import '../widgets/category_section.dart';
import '../widgets/contacts_section.dart';
import '../widgets/error_view.dart';
import '../widgets/hero_section.dart';
import '../widgets/how_to_order_section.dart';
import '../widgets/product_card.dart';
import '../widgets/why_section.dart';

/// Главный экран — как главная страница nova-steel.kz:
/// первый экран, «Что мы делаем», каталог, «Почему NovaSteel»,
/// «Как заказать» и контакты.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();

  /// Метка заголовка «Каталог», чтобы к нему прокручивать.
  final _catalogKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Плавно прокручивает экран к каталогу (кнопка «Смотреть каталог»).
  Future<void> _scrollToCatalog() async {
    var target = _catalogKey.currentContext;
    if (target == null && _scrollController.hasClients) {
      // Каталог ещё не построен (он ниже экрана) — сначала подъезжаем ближе.
      final position = _scrollController.position;
      await _scrollController.animateTo(
        min(position.maxScrollExtent, position.pixels + 900),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      target = _catalogKey.currentContext;
    }
    if (target != null && target.mounted) {
      await Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
      );
    }
  }

  /// Нажатие на категорию: фильтруем каталог и прокручиваем к нему.
  void _openCategory(String category) {
    context.read<ProductsCubit>().selectCategory(category);
    _scrollToCatalog();
  }

  @override
  Widget build(BuildContext context) {
    // watch в build: экран перестраивается при каждом новом состоянии.
    final state = context.watch<ProductsCubit>().state;

    return Scaffold(
      appBar: AppBar(
        title: const BrandLogo(),
        actions: [
          const CartBadge(),
          IconButton(
            tooltip: 'Профиль',
            onPressed: () => context.push('/profile'),
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      body: switch (state) {
        ProductsLoading() => const Center(child: CircularProgressIndicator()),
        ProductsError(:final message) => ErrorView(
            message: message,
            // read в обработчике нажатия: просто вызываем метод, без подписки.
            onRetry: () => context.read<ProductsCubit>().loadProducts(),
          ),
        ProductsLoaded loaded => _buildCatalog(loaded),
      },
    );
  }

  Widget _buildCatalog(ProductsLoaded state) {
    final products = state.visibleProducts;

    final slivers = <Widget>[
      SliverToBoxAdapter(
        child: HeroSection(onOpenCatalog: _scrollToCatalog),
      ),
      SliverToBoxAdapter(
        child: CategorySection(
          categories: state.categories,
          onSelect: _openCategory,
        ),
      ),
      SliverToBoxAdapter(
        child: CatalogFilter(
          key: _catalogKey,
          categories: [for (final c in state.categories) c.name],
          selected: state.category,
          // read в обработчике нажатия.
          onSelect: (category) =>
              context.read<ProductsCubit>().selectCategory(category),
        ),
      ),
      if (products.isEmpty)
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Text(
              'В этой категории пока нет товаров',
              textAlign: TextAlign.center,
            ),
          ),
        )
      else
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          // Число колонок зависит от ширины экрана: 2 на телефоне, больше на планшете.
          sliver: SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 240,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.62,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductCard(
                product: product,
                onTap: () => context.push('/product/${product.id}'),
              );
            },
          ),
        ),
      const SliverToBoxAdapter(child: WhySection()),
      const SliverToBoxAdapter(child: HowToOrderSection()),
      const SliverToBoxAdapter(child: ContactsSection()),
    ];

    return CustomScrollView(controller: _scrollController, slivers: slivers);
  }
}
