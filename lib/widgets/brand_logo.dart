import 'package:flutter/material.dart';

/// Логотип NovaSteel в шапке: монограмма «NS» + надпись, как на сайте.
/// В тёмной теме используется белая версия монограммы.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          isDark
              ? 'assets/images/logo_mark_white.png'
              : 'assets/images/logo_mark.png',
          height: 34,
          semanticLabel: 'NovaSteel',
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
