import 'package:dio/dio.dart';

import '../models/product.dart';

/// Понятная пользователю ошибка, которую UI показывает рядом с кнопкой «Повторить».
class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Работа с облачным REST API каталога (MockAPI.io).
class ApiService {
  ApiService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: baseUrl,
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
              ),
            );

  /// Адрес проекта NovaSteel на MockAPI.io (ресурс /products).
  static const String baseUrl = 'https://6b23ab443f297a0c915271d7.mockapi.io';

  final Dio _dio;

  /// GET /products — весь каталог.
  Future<List<Product>> fetchProducts() async {
    try {
      final response = await _dio.get<List<dynamic>>('/products');
      final data = response.data ?? const [];
      return data
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException(_messageFor(e));
    }
  }

  /// GET /products/:id — один товар (нужен для deep link).
  Future<Product> fetchProductById(String id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/products/$id');
      final data = response.data;
      if (data == null) throw const ApiException('Товар не найден.');
      return Product.fromJson(data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw const ApiException('Товар не найден.');
      }
      throw ApiException(_messageFor(e));
    }
  }

  String _messageFor(DioException e) => switch (e.type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout =>
          'Сервер долго не отвечает. Проверьте интернет.',
        DioExceptionType.connectionError => 'Нет подключения к интернету.',
        DioExceptionType.badResponse =>
          'Ошибка сервера (${e.response?.statusCode}).',
        _ => 'Что-то пошло не так. Попробуйте ещё раз.',
      };
}
