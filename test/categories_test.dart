import 'package:flutter_test/flutter_test.dart';
import 'package:narxoz_store/blocs/products/products_cubit.dart';
import 'package:narxoz_store/models/product.dart';
import 'package:narxoz_store/utils/formatters.dart';

import 'helpers/fakes.dart';

void main() {
  const table = Product(
    id: '2',
    name: 'Стол малый',
    category: 'Столы',
    description: '',
    price: 27600,
    unit: 'шт',
    images: [],
    inStock: true,
  );
  const sink = Product(
    id: '3',
    name: 'Мойка цельнотянутая',
    category: 'Мойки',
    description: '',
    price: 70000,
    unit: 'шт',
    images: [],
    inStock: true,
  );

  test('категории считаются как на сайте: количество и цена «от»', () {
    const state = ProductsLoaded(products: [testProduct, table, sink]);
    final categories = state.categories;

    expect(categories.map((c) => c.name), ['Мойки', 'Столы']);
    expect(categories.first.count, 2);
    expect(categories.first.minPrice, 44000);
    expect(categories.first.countLabel, '2 модели');
  });

  test('фильтр по категории', () {
    const state = ProductsLoaded(products: [testProduct, table, sink]);

    expect(state.withCategory('Столы').visibleProducts, [table]);
    expect(state.withCategory(null).visibleProducts.length, 3);
  });

  test('окончания: 1 модель, 3 модели, 5 моделей', () {
    String word(int n) => pluralize(n, 'модель', 'модели', 'моделей');
    expect(word(1), 'модель');
    expect(word(3), 'модели');
    expect(word(5), 'моделей');
    expect(word(11), 'моделей');
    expect(word(22), 'модели');
  });
}
