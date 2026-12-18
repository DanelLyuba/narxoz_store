import 'package:equatable/equatable.dart';

import 'product.dart';
import 'product_size.dart';

/// Уникальный ключ позиции: один и тот же товар разных размеров —
/// это разные строки корзины.
class CartItemKey {
  CartItemKey._();

  static String of(Product product, ProductSize? size) => size == null
      ? product.id
      : '${product.id}|${size.length}x${size.width}x${size.bowl ?? 0}';
}

/// Позиция в корзине: товар + выбранный размер + количество.
class CartItem extends Equatable {
  const CartItem({required this.product, this.size, required this.quantity});

  final Product product;
  final ProductSize? size;
  final int quantity;

  String get key => CartItemKey.of(product, size);

  /// Цена за штуку: из прайса выбранного размера.
  double get unitPrice => size?.price ?? product.price;

  double get total => unitPrice * quantity;

  CartItem copyWith({int? quantity}) => CartItem(
        product: product,
        size: size,
        quantity: quantity ?? this.quantity,
      );

  factory CartItem.fromJson(Map<String, dynamic> json) {
    final size = json['size'];
    return CartItem(
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
      size: size is Map<String, dynamic> ? ProductSize.fromJson(size) : null,
      quantity: (json['quantity'] as num? ?? 1).toInt(),
    );
  }

  Map<String, dynamic> toJson() => {
        'product': product.toJson(),
        if (size != null) 'size': size!.toJson(),
        'quantity': quantity,
      };

  @override
  List<Object?> get props => [key, quantity];
}
