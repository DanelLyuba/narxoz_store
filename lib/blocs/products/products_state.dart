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
  const ProductsLoaded({required this.products, this.category, this.query = ''});

  /// Весь каталог с сервера.
  final List<Product> products;

  /// Выбранная категория (null — все товары).
  final String? category;

  /// Текст из строки поиска.
  final String query;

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

  /// Товары с учётом выбранной категории и поиска.
  /// Ищем по названию, категории и латинскому slug (moyka, stol…),
  /// а ещё понимаем запрос в неправильной раскладке («vjqrf» = «мойка»).
  List<Product> get visibleProducts {
    final variants = searchVariants(query);
    return products.where((product) {
      final inCategory = category == null || product.category == category;
      final text = '${product.name} ${product.category} ${product.slug}'
          .toLowerCase();
      final matches =
          variants.isEmpty || variants.any((q) => text.contains(q));
      return inCategory && matches;
    }).toList();
  }

  ProductsLoaded withCategory(String? category) =>
      ProductsLoaded(products: products, category: category, query: query);

  ProductsLoaded withQuery(String query) =>
      ProductsLoaded(products: products, category: category, query: query);

  @override
  List<Object?> get props => [products, category, query];
}

/// Ошибка — показываем сообщение и кнопку «Повторить».
final class ProductsError extends ProductsState {
  const ProductsError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
