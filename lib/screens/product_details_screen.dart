import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/cart/cart_cubit.dart';
import '../blocs/products/products_cubit.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../models/product_size.dart';
import '../services/api_service.dart';
import '../utils/formatters.dart';
import '../widgets/cart_badge.dart';
import '../widgets/contact_actions.dart';
import '../widgets/error_view.dart';
import '../widgets/image_carousel.dart';
import '../widgets/size_selector.dart';

/// Экран товара. Получает только id, поэтому работает и по прямой ссылке.
class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.productId});

  final String productId;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  Product? _product;
  String? _error;

  @override
  void initState() {
    super.initState();
    // Сначала ищем товар в уже загруженном каталоге — тогда экран
    // показывается сразу и Hero-анимация успевает сработать.
    _product = _findInCatalog();
    if (_product == null) _fetchProduct();
  }

  Product? _findInCatalog() {
    final state = context.read<ProductsCubit>().state;
    if (state is! ProductsLoaded) return null;
    for (final product in state.products) {
      if (product.id == widget.productId) return product;
    }
    return null;
  }

  /// Товара нет в памяти (например, открыли по deep link) — грузим с сервера.
  Future<void> _fetchProduct() async {
    final api = context.read<ApiService>();
    try {
      final product = await api.fetchProductById(widget.productId);
      if (!mounted) return;
      setState(() => _product = product);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _error = e.message);
    }
  }

  void _retry() {
    setState(() => _error = null);
    _fetchProduct();
  }

  @override
  Widget build(BuildContext context) {
    final product = _product;
    if (product != null) return _ProductDetailsView(product: product);

    final error = _error;
    return Scaffold(
      appBar: AppBar(actions: const [CartBadge()]),
      body: error == null
          ? const Center(child: CircularProgressIndicator())
          : ErrorView(message: error, onRetry: _retry),
    );
  }
}

/// Сообщение для WhatsApp: модель, размер и цена.
String _orderMessage(Product product, ProductSize? size) {
  final sizeText = size == null ? '' : ', ${size.label}';
  final price = formatPrice(size?.price ?? product.price);
  return 'Здравствуйте! Хочу заказать: ${product.name}$sizeText — $price.';
}

class _ProductDetailsView extends StatefulWidget {
  const _ProductDetailsView({required this.product});

  final Product product;

  @override
  State<_ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<_ProductDetailsView> {
  /// Выбранный размер; по умолчанию первый из прайса, как на сайте.
  late ProductSize? _size =
      widget.product.sizes.isEmpty ? null : widget.product.sizes.first;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final product = widget.product;
    final size = _size;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name, overflow: TextOverflow.ellipsis),
        actions: const [CartBadge()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        // На планшете ограничиваем ширину, чтобы текст не растягивался.
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ImageCarousel(
                  images: product.images,
                  heroTag: 'product-image-${product.id}',
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.category.toUpperCase(),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(product.name, style: theme.textTheme.headlineSmall),
                      const SizedBox(height: 8),
                      Text(
                        formatPrice(size?.price ?? product.price),
                        style: theme.textTheme.headlineSmall,
                      ),
                      if (size != null)
                        Text(
                          'Цена за размер ${size.label}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      const SizedBox(height: 12),
                      Text(product.description,
                          style: theme.textTheme.bodyLarge),
                      if (size != null) ...[
                        const SizedBox(height: 20),
                        Text('Размер', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 10),
                        SizeSelector(
                          sizes: product.sizes,
                          selected: size,
                          widthLabel: product.widthLabel,
                          onChanged: (value) => setState(() => _size = value),
                        ),
                      ],
                      if (product.specs.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Text('Характеристики',
                            style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        for (final spec in product.specs)
                          _SpecRow(title: spec.title, value: spec.value),
                      ],
                      const SizedBox(height: 20),
                      const _ServiceInfo(),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () => openWhatsApp(
                          context,
                          'Здравствуйте! Нужен свой размер для «${product.name}».',
                        ),
                        icon: const Icon(Icons.straighten),
                        label: const Text('Нужен свой размер? Напишите нам'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _BottomBar(product: product, size: size),
    );
  }
}

/// Строка таблицы характеристик: название слева, значение справа.
class _SpecRow extends StatelessWidget {
  const _SpecRow({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Условия NovaSteel: сроки, доставка, установка, оплата.
class _ServiceInfo extends StatelessWidget {
  const _ServiceInfo();

  static const _rows = <(IconData, String)>[
    (Icons.schedule, 'Изготовим за 1–2 дня, свои размеры — до 5 дней'),
    (Icons.local_shipping_outlined, 'Бесплатная доставка по Алматы от 70 000 ₸'),
    (Icons.build_outlined, 'Бесплатная установка по Алматы'),
    (Icons.receipt_long_outlined, 'Счёт с НДС для юрлиц'),
    (Icons.public, 'В другие города — inDrive или транспортной компанией'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      color: theme.colorScheme.secondaryContainer,
      child: Column(
        children: [
          for (final (icon, text) in _rows)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 20, color: theme.colorScheme.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(text, style: theme.textTheme.bodyMedium),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Нижняя панель: цена выбранного размера, WhatsApp и «В корзину».
class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.product, required this.size});

  final Product product;
  final ProductSize? size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final price = size?.price ?? product.price;
    // watch: число «В корзине» обновится сразу после нажатия кнопки.
    final inCart = context
        .watch<CartCubit>()
        .state
        .quantityOf(CartItemKey.of(product, size));

    // Цена — отдельной строкой, кнопки — под ней: ничего не обрезается
    // даже на узком экране с крупным шрифтом.
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    formatPrice(price),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                if (inCart > 0)
                  Text(
                    'В корзине: $inCart',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton.outlined(
                  tooltip: 'Заказать в WhatsApp',
                  onPressed: () =>
                      openWhatsApp(context, _orderMessage(product, size)),
                  icon: const Icon(Icons.chat_bubble_outline),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      // read в обработчике нажатия.
                      context.read<CartCubit>().addProduct(product, size: size);
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          const SnackBar(
                            content: Text('Добавлено в корзину'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                    },
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text(
                      'В корзину',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
