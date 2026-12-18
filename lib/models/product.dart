import 'package:equatable/equatable.dart';

import 'product_size.dart';
import 'product_spec.dart';

/// Товар из каталога NovaSteel: мойка, стол, стеллаж или сушилка.
class Product extends Equatable {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.unit,
    required this.images,
    required this.inStock,
    this.slug = '',
    this.widthLabel = 'Ширина',
    this.specs = const [],
    this.sizes = const [],
  });

  final String id;
  final String slug;
  final String name;
  final String category;
  final String description;

  /// Минимальная цена («от …»).
  final double price;
  final String unit; // шт
  final List<String> images;
  final bool inStock;

  /// «Ширина» для моек и столов, «Глубина» для стеллажей и сушилок.
  final String widthLabel;
  final List<ProductSpec> specs;

  /// Прайс по размерам, как в таблице на сайте.
  final List<ProductSize> sizes;

  String get thumbnail => images.isNotEmpty ? images.first : '';

  /// Если размеров несколько, цена показывается как «от …».
  bool get hasPriceFrom => sizes.length > 1;

  /// Типобезопасный разбор JSON: у каждого поля есть запасное значение,
  /// поэтому «кривой» ответ сервера не уронит приложение.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      slug: json['slug'] as String? ?? '',
      name: json['name'] as String? ?? 'Без названия',
      category: json['category'] as String? ?? 'Прочее',
      description: json['description'] as String? ?? '',
      // Цена может прийти как int (44000) или double (44000.5),
      // поэтому сначала читаем как num, а потом переводим в double.
      price: (json['price'] as num? ?? 0).toDouble(),
      unit: json['unit'] as String? ?? 'шт',
      images: (json['images'] as List<dynamic>? ?? const [])
          .map((image) => image.toString())
          .toList(),
      inStock: json['inStock'] as bool? ?? true,
      widthLabel: json['widthLabel'] as String? ?? 'Ширина',
      specs: (json['specs'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(ProductSpec.fromJson)
          .toList(),
      sizes: (json['sizes'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(ProductSize.fromJson)
          .toList(),
    );
  }

  /// Нужен, чтобы сохранять корзину на диск (шаг 6).
  Map<String, dynamic> toJson() => {
        'id': id,
        'slug': slug,
        'name': name,
        'category': category,
        'description': description,
        'price': price,
        'unit': unit,
        'images': images,
        'inStock': inStock,
        'widthLabel': widthLabel,
        'specs': specs.map((spec) => spec.toJson()).toList(),
        'sizes': sizes.map((size) => size.toJson()).toList(),
      };

  @override
  List<Object?> get props => [id];
}
