import 'package:equatable/equatable.dart';

import '../utils/formatters.dart';

/// Категория для блока «Что мы делаем»: «Мойки · 3 модели · от 44 000 ₸».
class CategorySummary extends Equatable {
  const CategorySummary({
    required this.name,
    required this.count,
    required this.minPrice,
    required this.image,
  });

  final String name;
  final int count;
  final double minPrice;
  final String image;

  String get countLabel =>
      '$count ${pluralize(count, 'модель', 'модели', 'моделей')}';

  @override
  List<Object?> get props => [name, count, minPrice, image];
}
