import 'package:flutter/material.dart';

/// Блок «Как заказать»: три шага.
class HowToOrderSection extends StatelessWidget {
  const HowToOrderSection({super.key});

  static const _steps = <(String, String)>[
    ('Выберите модель',
        'В каталоге видна цена каждого размера. Нет нужного — пришлите свои размеры.'),
    ('Напишите в WhatsApp', 'Менеджер уточнит детали, сроки и итоговую сумму.'),
    ('Получите заказ',
        'По Алматы — бесплатно от 70 000 ₸. В другие города — inDrive или транспортной компанией.'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 32, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Как заказать', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 640 ? 3 : 1;
              const spacing = 12.0;
              final width =
                  ((constraints.maxWidth - spacing * (columns - 1)) / columns)
                      .floorToDouble();
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (var i = 0; i < _steps.length; i++)
                    Container(
                      width: width,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        border: Border(
                          top: BorderSide(
                            color: theme.colorScheme.primary,
                            width: 3,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: theme.colorScheme.primary,
                            foregroundColor: theme.colorScheme.onPrimary,
                            child: Text('${i + 1}'),
                          ),
                          const SizedBox(height: 12),
                          Text(_steps[i].$1, style: theme.textTheme.titleSmall),
                          const SizedBox(height: 6),
                          Text(_steps[i].$2, style: theme.textTheme.bodyMedium),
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
