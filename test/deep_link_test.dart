import 'package:flutter_test/flutter_test.dart';
import 'package:narxoz_store/router/app_router.dart';

void main() {
  test('deep link narxoz://store/product/5 ведёт на /product/5', () {
    expect(normalizeDeepLink('/store/product/5'), '/product/5');
    expect(normalizeDeepLink('/store'), '/');
    expect(normalizeDeepLink('/product/5'), isNull); // уже правильный путь
    expect(normalizeDeepLink('/'), isNull);
  });
}
