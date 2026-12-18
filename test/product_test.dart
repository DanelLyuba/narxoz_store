import 'package:flutter_test/flutter_test.dart';
import 'package:narxoz_store/models/product.dart';

void main() {
  test('fromJson превращает целую цену в double', () {
    final product = Product.fromJson({
      'id': '1',
      'name': 'Мойка сварная',
      'price': 44000, // int из API
      'images': ['https://example.com/a.png'],
    });

    expect(product.price, isA<double>());
    expect(product.price, 44000.0);
    expect(product.unit, 'шт'); // сработало запасное значение
  });

  test('fromJson не падает, если полей не хватает', () {
    final product = Product.fromJson({'id': 2});

    expect(product.id, '2');
    expect(product.name, 'Без названия');
    expect(product.images, isEmpty);
    expect(product.sizes, isEmpty);
  });

  test('fromJson читает прайс по размерам и характеристики', () {
    final product = Product.fromJson({
      'id': '1',
      'name': 'Мойка сварная',
      'price': 44000,
      'specs': [
        {'title': 'Чаша', 'value': 'AISI 430'},
      ],
      'sizes': [
        {'length': 600, 'width': 600, 'bowl': 250, 'price': 44000},
        {'length': 1200, 'width': 700, 'price': 59900.5},
      ],
    });

    expect(product.sizes.length, 2);
    expect(product.sizes.first.label, '600 × 600 мм, чаша 250 мм');
    expect(product.sizes.last.bowl, isNull);
    expect(product.sizes.last.price, 59900.5);
    expect(product.hasPriceFrom, isTrue);
    expect(product.specs.single.value, 'AISI 430');
  });

  test('toJson и fromJson дают тот же товар', () {
    final product = Product.fromJson({
      'id': '3',
      'name': 'Стол разделочный',
      'price': 27600.5,
      'unit': 'шт',
      'images': ['a', 'b'],
      'inStock': false,
      'sizes': [
        {'length': 600, 'width': 700, 'price': 30000},
      ],
    });

    final copy = Product.fromJson(product.toJson());

    expect(copy, product);
    expect(copy.price, 27600.5);
    expect(copy.inStock, isFalse);
    expect(copy.images, ['a', 'b']);
    expect(copy.sizes, product.sizes);
  });
}
