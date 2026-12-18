import 'package:flutter/material.dart';

import '../models/category_summary.dart';
import '../utils/formatters.dart';
import 'product_image.dart';

/// Блок «Что мы делаем»: карточки категорий с количеством моделей и ценой «от».
class CategorySection extends StatelessWidget {
  const CategorySection({
    super.key,
    required this.categories,
    required this.onSelect,
  });

  final List<CategorySummary> categories;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Что мы делаем', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 6),
          Text(
            'Цена зависит от размера — точная сумма видна в карточке каждого товара.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          // 2 колонки на телефоне, 4 на планшете.
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 640 ? 4 : 2;
              const spacing = 12.0;
              final width =
                  ((constraints.maxWidth - spacing * (columns - 1)) / columns)
                      .floorToDouble();
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (final category in categories)
                    SizedBox(
                      width: width,
                      child: _CategoryCard(
                        category: category,
                        onTap: () => onSelect(category.name),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.onTap});

  final CategorySummary category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 1.3,
              child: ColoredBox(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: ProductImage(url: category.image, fit: BoxFit.contain),
                ),
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(category.name, style: theme.textTheme.titleMedium),
                  Text(
                    category.countLabel,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'от ${formatPrice(category.minPrice)}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Смотреть модели →',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
