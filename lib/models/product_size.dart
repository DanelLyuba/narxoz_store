import 'package:equatable/equatable.dart';

/// Один размер из прайса: длина × ширина (или глубина) и цена.
/// У моек есть ещё глубина чаши [bowl].
class ProductSize extends Equatable {
  const ProductSize({
    required this.length,
    required this.width,
    this.bowl,
    required this.price,
  });

  final int length;
  final int width;
  final int? bowl;
  final double price;

  /// «1200 × 600 мм» или «600 × 600 мм, чаша 250 мм».
  String get label => bowl == null
      ? '$length × $width мм'
      : '$length × $width мм, чаша $bowl мм';

  factory ProductSize.fromJson(Map<String, dynamic> json) => ProductSize(
        length: (json['length'] as num? ?? 0).toInt(),
        width: (json['width'] as num? ?? 0).toInt(),
        bowl: (json['bowl'] as num?)?.toInt(),
        price: (json['price'] as num? ?? 0).toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'length': length,
        'width': width,
        if (bowl != null) 'bowl': bowl,
        'price': price,
      };

  @override
  List<Object?> get props => [length, width, bowl, price];
}
