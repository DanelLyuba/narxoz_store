import 'package:equatable/equatable.dart';

/// Строка характеристик: «Чаша — Сварная, AISI 430, 0,8 мм».
class ProductSpec extends Equatable {
  const ProductSpec({required this.title, required this.value});

  final String title;
  final String value;

  factory ProductSpec.fromJson(Map<String, dynamic> json) => ProductSpec(
        title: json['title'] as String? ?? '',
        value: json['value'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {'title': title, 'value': value};

  @override
  List<Object?> get props => [title, value];
}
