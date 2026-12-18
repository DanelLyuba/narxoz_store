import 'package:flutter/material.dart';

/// Блок «Почему NovaSteel».
class WhySection extends StatelessWidget {
  const WhySection({super.key});

  static const _items = <(IconData, String, String)>[
    (Icons.factory_outlined, 'Свой цех в Алматы', 'Делаем сами, без посредников.'),
    (Icons.verified_outlined, 'Точная цена сразу',
        'Цена каждого размера указана — не нужно ждать расчёта менеджера.'),
    (Icons.straighten, 'Под ваши размеры',
        'Индивидуальный заказ — до 5 дней. Пристенный борт уберём, если не нужен, — цена та же.'),
    (Icons.description_outlined, 'Для юрлиц',
        'Счёт с НДС при безналичной оплате.'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 32, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Почему NovaSteel', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              // Крупный системный шрифт → одна колонка, чтобы слова не рвались.
              final textScale =
                  MediaQuery.textScalerOf(context).scale(14) / 14;
              final columns = constraints.maxWidth >= 640
                  ? 4
                  : (constraints.maxWidth / textScale >= 260 ? 2 : 1);
              const spacing = 12.0;
              final width =
                  ((constraints.maxWidth - spacing * (columns - 1)) / columns)
                      .floorToDouble();
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (final (icon, title, text) in _items)
                    Container(
                      width: width,
                      padding: const EdgeInsets.all(16),
                      color: theme.colorScheme.secondaryContainer,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(icon, color: theme.colorScheme.primary),
                          const SizedBox(height: 12),
                          Text(title, style: theme.textTheme.titleSmall),
                          const SizedBox(height: 6),
                          Text(text, style: theme.textTheme.bodySmall),
                        ],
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
