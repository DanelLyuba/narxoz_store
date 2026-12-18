import 'package:flutter/material.dart';

/// Полоса преимуществ: цены, сроки, доставка, установка.
/// 2 колонки на телефоне, 4 на планшете — ничего не вылезает за экран.
class FeatureStrip extends StatelessWidget {
  const FeatureStrip({super.key});

  static const _features = <(IconData, String, String)>[
    (Icons.verified_outlined, 'Цены от 27 600 ₸', 'на каждый размер'),
    (Icons.schedule, 'За 1–2 дня', 'изготовим столы и стеллажи'),
    (Icons.local_shipping_outlined, 'Доставка бесплатно',
        'по Алматы от 70 000 ₸'),
    (Icons.build_outlined, 'Установка бесплатно', 'соберём и установим'),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Крупный системный шрифт → одна колонка, чтобы слова не рвались.
        final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
        final columns = constraints.maxWidth >= 640
            ? 4
            : (constraints.maxWidth / textScale >= 260 ? 2 : 1);
        // -2: запас на рамку контейнера.
        final itemWidth = ((constraints.maxWidth - 2) / columns).floorToDouble();

        return DecoratedBox(
          decoration: BoxDecoration(
            color: scheme.surface,
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Wrap(
            children: [
              for (final (icon, title, subtitle) in _features)
                SizedBox(
                  width: itemWidth,
                  child: _FeatureTile(
                    icon: icon,
                    title: title,
                    subtitle: subtitle,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            color: theme.colorScheme.secondaryContainer,
            child: Icon(icon, size: 20, color: theme.colorScheme.primary),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, style: theme.textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
