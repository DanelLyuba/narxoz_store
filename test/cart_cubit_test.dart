import 'package:flutter_test/flutter_test.dart';
import 'package:narxoz_store/blocs/cart/cart_cubit.dart';
import 'package:narxoz_store/models/cart_item.dart';
import 'package:narxoz_store/models/product_size.dart';
import 'package:narxoz_store/screens/cart_screen.dart';
import 'package:narxoz_store/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/fakes.dart';

Future<StorageService> _emptyStorage() async {
  SharedPreferences.setMockInitialValues({});
  return StorageService(await SharedPreferences.getInstance());
}

void main() {
  test('один размер дважды — количество 2, другой размер — новая строка', () async {
    final cart = CartCubit(await _emptyStorage());

    cart.addProduct(testProduct, size: testProduct.sizes[0]);
    cart.addProduct(testProduct, size: testProduct.sizes[0]);
    cart.addProduct(testProduct, size: testProduct.sizes[1]);

    expect(cart.state.items.length, 2);
    expect(cart.state.totalQuantity, 3);
    expect(cart.state.totalPrice, 44000 * 2 + 57000);
  });

  test('decrement при количестве 1 удаляет позицию', () async {
    final cart = CartCubit(await _emptyStorage());
    final key = CartItemKey.of(testProduct, testProduct.sizes[0]);

    cart.addProduct(testProduct, size: testProduct.sizes[0]);
    cart.decrement(key);

    expect(cart.state.isEmpty, isTrue);
  });

  test('сообщение для WhatsApp содержит размеры и итог', () {
    const items = [
      CartItem(product: testProduct, size: ProductSize(length: 600, width: 600, bowl: 250, price: 44000), quantity: 2),
    ];

    final message = buildOrderMessage(items);

    expect(message, contains('600 × 600 мм, чаша 250 мм'));
    expect(message, contains('× 2 = 88 000 ₸'));
    expect(message, contains('Итого: 88 000 ₸'));
  });

  test('корзина с размерами восстанавливается после «перезапуска»', () async {
    final storage = await _emptyStorage();

    final firstLaunch = CartCubit(storage);
    firstLaunch.addProduct(testProduct, size: testProduct.sizes[1], quantity: 3);
    await firstLaunch.close();

    // Новый cubit = приложение открыли заново.
    final secondLaunch = CartCubit(storage);

    expect(secondLaunch.state.totalQuantity, 3);
    expect(secondLaunch.state.items.first.size, testProduct.sizes[1]);
    expect(secondLaunch.state.totalPrice, 57000 * 3);
  });
}
