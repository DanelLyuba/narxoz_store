import 'package:flutter_test/flutter_test.dart';
import 'package:narxoz_store/models/product.dart';

void main() {
  test('fromJson превращает целую цену в double', () {
    final product = Product.fromJson({
      'id': '1',
      'name': 'Мойка односекционная',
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
  });

  test('toJson и fromJson дают тот же товар', () {
    final product = Product.fromJson({
      'id': '3',
      'name': 'Стол разделочный',
      'price': 27600.5,
      'unit': 'шт',
      'images': ['a', 'b'],
      'inStock': false,
    });

    final copy = Product.fromJson(product.toJson());

    expect(copy, product);
    expect(copy.price, 27600.5);
    expect(copy.inStock, isFalse);
    expect(copy.images, ['a', 'b']);
  });
}
