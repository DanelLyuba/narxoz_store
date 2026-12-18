import 'package:flutter/material.dart';

import '../models/product_size.dart';

/// Выбор размера, как на сайте: длина → ширина (глубина) → глубина чаши.
/// Цена берётся из прайса для выбранного сочетания.
class SizeSelector extends StatelessWidget {
  const SizeSelector({
    super.key,
    required this.sizes,
    required this.selected,
    required this.widthLabel,
    required this.onChanged,
  });

  final List<ProductSize> sizes;
  final ProductSize selected;
  final String widthLabel;
  final ValueChanged<ProductSize> onChanged;

  @override
  Widget build(BuildContext context) {
    final lengths = _unique(sizes.map((size) => size.length));
    final widths = _unique(sizes
        .where((size) => size.length == selected.length)
        .map((size) => size.width));
    final bowls = _unique(sizes
        .where((size) =>
            size.length == selected.length &&
            size.width == selected.width &&
            size.bowl != null)
        .map((size) => size.bowl!));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _OptionGroup(
          title: 'Длина, мм',
          values: lengths,
          selected: selected.length,
          onSelected: (length) => onChanged(_pick(length: length)),
        ),
        _OptionGroup(
          title: '$widthLabel, мм',
          values: widths,
          selected: selected.width,
          onSelected: (width) =>
              onChanged(_pick(length: selected.length, width: width)),
        ),
        if (bowls.isNotEmpty)
          _OptionGroup(
            title: 'Глубина чаши, мм',
            values: bowls,
            selected: selected.bowl,
            onSelected: (bowl) => onChanged(_pick(
              length: selected.length,
              width: selected.width,
              bowl: bowl,
            )),
          ),
      ],
    );
  }

  /// Подбирает размер: сначала точное совпадение, иначе ближайший подходящий.
  ProductSize _pick({required int length, int? width, int? bowl}) {
    final sameLength = sizes.where((size) => size.length == length).toList();
    final wantedWidth = width ?? selected.width;
    final wantedBowl = bowl ?? selected.bowl;
    return sameLength.firstWhere(
      (size) => size.width == wantedWidth && size.bowl == wantedBowl,
      orElse: () => sameLength.firstWhere(
        (size) => size.width == wantedWidth,
        orElse: () => sameLength.first,
      ),
    );
  }

  static List<int> _unique(Iterable<int> values) =>
      values.toSet().toList()..sort();
}

class _OptionGroup extends StatelessWidget {
  const _OptionGroup({
    required this.title,
    required this.values,
    required this.selected,
    required this.onSelected,
  });

  final String title;
  final List<int> values;
  final int? selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          // Wrap переносит чипы на новую строку — ничего не вылезает за экран.
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final value in values)
                ChoiceChip(
                  label: Text('$value'),
                  selected: value == selected,
                  showCheckmark: false,
                  onSelected: (isSelected) => onSelected(value),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
