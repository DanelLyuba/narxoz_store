part of 'cart_cubit.dart';

/// Состояние корзины. Одно на всё приложение.
class CartState extends Equatable {
  const CartState({this.items = const []});

  final List<CartItem> items;

  bool get isEmpty => items.isEmpty;

  /// Число для бейджа на иконке корзины.
  int get totalQuantity =>
      items.fold<int>(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      items.fold<double>(0, (sum, item) => sum + item.total);

  /// Сколько штук этой позиции (товар + размер) уже в корзине.
  int quantityOf(String key) {
    for (final item in items) {
      if (item.key == key) return item.quantity;
    }
    return 0;
  }

  @override
  List<Object?> get props => [items];
}
