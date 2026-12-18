import 'package:flutter_test/flutter_test.dart';
import 'package:narxoz_store/blocs/products/products_cubit.dart';
import 'package:narxoz_store/models/product.dart';
import 'package:narxoz_store/utils/debouncer.dart';
import 'package:narxoz_store/utils/search_utils.dart';

import 'helpers/fakes.dart';

void main() {
  test('поиск фильтрует по названию и категории без учёта регистра', () {
    const table = Product(
      id: '2',
      slug: 'stol-ocinkovka',
      name: 'Стол разборный',
      category: 'Столы',
      description: '',
      price: 32400,
      unit: 'шт',
      images: [],
      inStock: true,
    );
    const state = ProductsLoaded(products: [testProduct, table]);

    expect(state.withQuery('СТОЛ').visibleProducts, [table]);
    expect(state.withQuery('мойк').visibleProducts, [testProduct]);
    expect(state.withQuery('').visibleProducts.length, 2);
    // Неправильная раскладка: «cnjk» = «стол».
    expect(state.withQuery('cnjk').visibleProducts, [table]);
    // Латиница из адреса на сайте.
    expect(state.withQuery('stol').visibleProducts, [table]);
    // Поиск работает вместе с фильтром категории.
    expect(
      state.withCategory('Мойки').withQuery('стол').visibleProducts,
      isEmpty,
    );
  });

  test('исправление раскладки: vjqrf → мойка', () {
    expect(fixKeyboardLayout('vjqrf'), 'мойка');
    expect(fixKeyboardLayout('cnjk'), 'стол');
    expect(searchVariants('стол'), ['стол']);
  });

  test('Debouncer выполняет только последний вызов', () async {
    final debouncer = Debouncer(delay: const Duration(milliseconds: 50));
    final calls = <String>[];

    debouncer.run(() => calls.add('м'));
    debouncer.run(() => calls.add('мо'));
    debouncer.run(() => calls.add('мой'));
    await Future<void>.delayed(const Duration(milliseconds: 120));

    expect(calls, ['мой']);
  });
}
