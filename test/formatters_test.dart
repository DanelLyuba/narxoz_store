import 'package:flutter_test/flutter_test.dart';
import 'package:narxoz_store/utils/formatters.dart';

void main() {
  test('formatPrice разделяет тысячи пробелами', () {
    expect(formatPrice(385000), '385 000 ₸');
    expect(formatPrice(3900), '3 900 ₸');
    expect(formatPrice(38500000), '38 500 000 ₸');
    expect(formatPrice(900), '900 ₸');
  });
}
