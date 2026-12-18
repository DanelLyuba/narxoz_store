import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/cart/cart_cubit.dart';
import '../models/cart_item.dart';
import '../utils/formatters.dart';
import 'product_image.dart';
import 'quantity_selector.dart';

/// Строка корзины: фото, название, размер, цена и кнопки количества.
class CartItemTile extends StatelessWidget {
  const CartItemTile({super.key, required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final product = item.product;
    final size = item.size;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            SizedBox(
              width: 72,
              height: 72,
              child: ColoredBox(
                color: Colors.white,
                child: ProductImage(url: product.thumbnail, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall,
                  ),
                  if (size != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      size.label,
                      maxLines: 2,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: 4),
                  Text(
                    formatPrice(item.total),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            QuantitySelector(
              quantity: item.quantity,
              // read в обработчиках: только вызываем методы.
              onIncrement: () => context.read<CartCubit>().increment(item.key),
              onDecrement: () => context.read<CartCubit>().decrement(item.key),
            ),
          ],
        ),
      ),
    );
  }
}
