import 'package:flutter/material.dart';

/// Заголовок «Каталог» и фильтр по категориям: Все · Мойки · Столы …
class CatalogFilter extends StatelessWidget {
  const CatalogFilter({
    super.key,
    required this.categories,
    required this.selected,
    required this.onSelect,
  });

  final List<String> categories;

  /// null — показываем все товары.
  final String? selected;
  final ValueChanged<String?> onSelect;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Каталог', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          // Горизонтальная прокрутка: на узком экране чипы не вылезают за край.
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _chip('Все', selected == null, () => onSelect(null)),
                for (final category in categories)
                  _chip(category, selected == category,
                      () => onSelect(category)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, bool isSelected, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        showCheckmark: false,
        onSelected: (value) => onTap(),
      ),
    );
  }
}
