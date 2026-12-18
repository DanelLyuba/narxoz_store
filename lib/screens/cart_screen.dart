import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../blocs/auth/auth_cubit.dart';
import '../blocs/cart/cart_cubit.dart';
import '../models/cart_item.dart';
import '../utils/formatters.dart';
import '../widgets/cart_item_tile.dart';
import '../widgets/contact_actions.dart';

/// Текст заказа для WhatsApp: все позиции с размерами и итог.
String buildOrderMessage(List<CartItem> items, {String? customer}) {
  final buffer = StringBuffer('Здравствуйте! Хочу оформить заказ:\n');
  for (var i = 0; i < items.length; i++) {
    final item = items[i];
    final size = item.size == null ? '' : ' (${item.size!.label})';
    buffer.writeln(
      '${i + 1}. ${item.product.name}$size × ${item.quantity} = '
      '${formatPrice(item.total)}',
    );
  }
  final total = items.fold<double>(0, (sum, item) => sum + item.total);
  buffer.write('Итого: ${formatPrice(total)}');
  if (customer != null) buffer.write('\nКлиент: $customer');
  return buffer.toString();
}

/// Экран корзины. Изменения сразу видны в бейдже на других экранах.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  Future<void> _confirmClear(BuildContext context) async {
    final cart = context.read<CartCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Очистить корзину?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Очистить'),
          ),
        ],
      ),
    );
    if (confirmed ?? false) cart.clear();
  }

  /// Заказ отправляется менеджеру в WhatsApp — как на сайте.
  void _checkout(BuildContext context) {
    final items = context.read<CartCubit>().state.items;
    // Если клиент вошёл — подписываем заявку его именем.
    final auth = context.read<AuthCubit>().state;
    final customer = auth is AuthLoggedIn
        ? (auth.session.displayName.isEmpty
            ? auth.session.username
            : auth.session.displayName)
        : null;
    openWhatsApp(context, buildOrderMessage(items, customer: customer));
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartCubit>().state;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Корзина'),
        actions: [
          if (!cart.isEmpty)
            IconButton(
              tooltip: 'Очистить',
              onPressed: () => _confirmClear(context),
              icon: const Icon(Icons.delete_sweep_outlined),
            ),
        ],
      ),
      body: cart.isEmpty
          ? const _EmptyCart()
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: cart.items.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final item = cart.items[index];
                // Свайп влево — удалить позицию.
                return Dismissible(
                  key: ValueKey(item.key),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    color: Theme.of(context).colorScheme.errorContainer,
                    child: const Icon(Icons.delete_outline),
                  ),
                  onDismissed: (direction) =>
                      context.read<CartCubit>().remove(item.key),
                  child: CartItemTile(item: item),
                );
              },
            ),
      bottomNavigationBar: cart.isEmpty
          ? null
          : _CheckoutBar(
              total: cart.totalPrice,
              onCheckout: () => _checkout(context),
            ),
    );
  }
}

class _CheckoutBar extends StatelessWidget {
  const _CheckoutBar({required this.total, required this.onCheckout});

  final double total;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // «Итого» и сумма — строкой, кнопка на всю ширину под ними:
    // сумма всегда видна, даже с крупным шрифтом.
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text('Итого', style: theme.textTheme.titleMedium),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    formatPrice(total),
                    textAlign: TextAlign.end,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: onCheckout,
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text(
                'Заказать в WhatsApp',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.shopping_cart_outlined, size: 64),
            const SizedBox(height: 16),
            const Text('Корзина пуста', textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.go('/'),
              child: const Text('Перейти в каталог'),
            ),
          ],
        ),
      ),
    );
  }
}
