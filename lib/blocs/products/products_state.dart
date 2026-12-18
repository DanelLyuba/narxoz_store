part of 'products_cubit.dart';

/// Три состояния каталога: загрузка → успех → ошибка.
sealed class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object?> get props => [];
}

/// Идёт загрузка — показываем спиннер.
final class ProductsLoading extends ProductsState {
  const ProductsLoading();
}

/// Данные получены — показываем каталог.
final class ProductsLoaded extends ProductsState {
  const ProductsLoaded({required this.products, this.category});

  /// Весь каталог с сервера.
  final List<Product> products;

  /// Выбранная категория (null — все товары).
  final String? category;

  /// Категории для блока «Что мы делаем»: количество моделей и цена «от».
  List<CategorySummary> get categories {
    final result = <String, CategorySummary>{};
    for (final product in products) {
      final current = result[product.category];
      result[product.category] = current == null
          ? CategorySummary(
              name: product.category,
              count: 1,
              minPrice: product.price,
              image: product.thumbnail,
            )
          : CategorySummary(
              name: current.name,
              count: current.count + 1,
              minPrice: product.price < current.minPrice
                  ? product.price
                  : current.minPrice,
              image: current.image,
            );
    }
    return result.values.toList();
  }

  /// Товары выбранной категории (или все).
  List<Product> get visibleProducts => category == null
      ? products
      : products.where((product) => product.category == category).toList();

  ProductsLoaded withCategory(String? category) =>
      ProductsLoaded(products: products, category: category);

  @override
  List<Object?> get props => [products, category];
}

/// Ошибка — показываем сообщение и кнопку «Повторить».
final class ProductsError extends ProductsState {
  const ProductsError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
