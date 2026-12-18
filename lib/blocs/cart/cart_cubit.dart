import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/cart_item.dart';
import '../../models/product.dart';
import '../../models/product_size.dart';
import '../../services/storage_service.dart';

part 'cart_state.dart';

/// Глобальная корзина. Любой экран, который делает watch, обновится сам.
class CartCubit extends Cubit<CartState> {
  /// При создании сразу читаем сохранённую корзину с диска.
  CartCubit(StorageService storage)
      : _storage = storage,
        super(CartState(items: storage.loadCart()));

  final StorageService _storage;

  /// Вызывается при КАЖДОМ изменении состояния — тут и сохраняем на диск.
  /// Поэтому корзина переживает полное закрытие приложения.
  @override
  void onChange(Change<CartState> change) {
    super.onChange(change);
    _storage.saveCart(change.nextState.items);
  }

  void addProduct(Product product, {ProductSize? size, int quantity = 1}) {
    final key = CartItemKey.of(product, size);
    final items = [...state.items];
    final index = items.indexWhere((item) => item.key == key);
    if (index == -1) {
      items.add(CartItem(product: product, size: size, quantity: quantity));
    } else {
      final item = items[index];
      items[index] = item.copyWith(quantity: item.quantity + quantity);
    }
    emit(CartState(items: items));
  }

  void increment(String key) => _changeQuantity(key, 1);

  /// При количестве 1 позиция удаляется из корзины.
  void decrement(String key) => _changeQuantity(key, -1);

  void remove(String key) {
    emit(CartState(
      items: state.items.where((item) => item.key != key).toList(),
    ));
  }

  void clear() => emit(const CartState());

  void _changeQuantity(String key, int delta) {
    final items = <CartItem>[];
    for (final item in state.items) {
      if (item.key != key) {
        items.add(item);
        continue;
      }
      final quantity = item.quantity + delta;
      if (quantity > 0) items.add(item.copyWith(quantity: quantity));
    }
    emit(CartState(items: items));
  }
}
