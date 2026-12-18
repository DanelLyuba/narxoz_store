import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../blocs/cart/cart_cubit.dart';

/// Иконка корзины с количеством товаров.
/// Стоит на нескольких экранах и обновляется на всех одновременно.
class CartBadge extends StatelessWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context) {
    // watch: перестраиваем иконку при каждом изменении корзины.
    final count = context.watch<CartCubit>().state.totalQuantity;

    return IconButton(
      tooltip: 'Корзина',
      onPressed: () => context.push('/cart'),
      icon: Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        child: const Icon(Icons.shopping_cart_outlined),
      ),
    );
  }
}
