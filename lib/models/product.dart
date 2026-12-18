import 'package:equatable/equatable.dart';

/// Товар из каталога: мойка, стол, стеллаж или сушилка из нержавейки.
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
  });

  final String id;
  final String name;
  final String category;
  final String description;
  final double price;
  final String unit; // шт, компл
  final List<String> images;
  final bool inStock;

  String get thumbnail => images.isNotEmpty ? images.first : '';

  /// Типобезопасный разбор JSON: у каждого поля есть запасное значение,
  /// поэтому «кривой» ответ сервера не уронит приложение.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      name: json['name'] as String? ?? 'Без названия',
      category: json['category'] as String? ?? 'Прочее',
      description: json['description'] as String? ?? '',
      // Цена может прийти как int (385000) или double (385000.5),
      // поэтому сначала читаем как num, а потом переводим в double.
      price: (json['price'] as num? ?? 0).toDouble(),
      unit: json['unit'] as String? ?? 'шт',
      images: (json['images'] as List<dynamic>? ?? const [])
          .map((image) => image.toString())
          .toList(),
      inStock: json['inStock'] as bool? ?? true,
    );
  }

  /// Нужен, чтобы сохранять корзину на диск (шаг 6).
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'description': description,
        'price': price,
        'unit': unit,
        'images': images,
        'inStock': inStock,
      };

  @override
  List<Object?> get props => [id];
}
