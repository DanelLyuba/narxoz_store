import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Логотип «NS NOVASTEEL / ALMATY» как на сайте.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          color: isDark ? Colors.white : AppColors.navy,
          child: Text(
            'NS',
            style: TextStyle(
              color: isDark ? AppColors.navy : Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 15,
              letterSpacing: -0.5,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Text.rich(
            TextSpan(
              children: [
                const TextSpan(
                  text: 'NOVASTEEL',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                TextSpan(
                  text: ' / ALMATY',
                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                ),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 16, color: theme.colorScheme.onSurface),
          ),
        ),
      ],
    );
  }
}
