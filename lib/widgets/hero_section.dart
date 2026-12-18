import 'package:flutter/material.dart';

import 'contact_actions.dart';
import 'feature_strip.dart';
import 'product_image.dart';

/// Первый экран как на сайте: заголовок, кнопки, фото кухни, преимущества.
class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onOpenCatalog});

  final VoidCallback onOpenCatalog;

  static const imageUrl = 'https://nova-steel.kz/industrial-kitchen.png';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Мойки, столы и стеллажи из нержавеющей стали',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 10),
          Text(
            'Цену каждой модели видно сразу — без звонка и запроса. '
            'Столы и стеллажи изготовим за 1–2 дня.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: onOpenCatalog,
            child: const Text('Смотреть каталог с ценами →'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => openWhatsApp(context),
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text('Написать в WhatsApp'),
          ),
          const SizedBox(height: 16),
          const AspectRatio(
            aspectRatio: 16 / 10,
            child: ProductImage(url: imageUrl),
          ),
          const SizedBox(height: 16),
          const FeatureStrip(),
        ],
      ),
    );
  }
}
