import 'package:narxoz_store/models/product.dart';
import 'package:narxoz_store/models/product_size.dart';
import 'package:narxoz_store/models/product_spec.dart';
import 'package:narxoz_store/services/api_service.dart';

/// Тестовый товар без картинок, чтобы в тестах не было сетевых запросов.
const testProduct = Product(
  id: '1',
  name: 'Мойка односекционная',
  category: 'Мойки',
  description: 'Тестовое описание',
  price: 44000,
  unit: 'шт',
  images: [],
  inStock: true,
  specs: [ProductSpec(title: 'Чаша', value: 'AISI 430')],
  sizes: [
    ProductSize(length: 600, width: 600, bowl: 250, price: 44000),
    ProductSize(length: 1200, width: 600, bowl: 250, price: 57000),
  ],
);

/// API без интернета: сразу возвращает тестовые данные.
class FakeApiService extends ApiService {
  @override
  Future<List<Product>> fetchProducts() async => [testProduct];

  @override
  Future<Product> fetchProductById(String id) async => testProduct;
}
