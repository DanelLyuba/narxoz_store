import 'package:flutter/material.dart';

import '../services/contact_service.dart';
import '../theme/app_theme.dart';
import 'contact_actions.dart';

/// Тёмно-синий блок «Нужен свой размер?» + контакты + подвал, как на сайте.
class ContactsSection extends StatelessWidget {
  const ContactsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(top: 32),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      color: AppColors.navy,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Нужен свой размер или не нашли модель?',
            style: theme.textTheme.headlineSmall?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          const Text(
            'Пришлите размеры в WhatsApp — посчитаем стоимость.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.navy,
            ),
            onPressed: () => openWhatsApp(
              context,
              'Здравствуйте! Нужен свой размер, подскажите стоимость.',
            ),
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text('Написать в WhatsApp'),
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.white24),
          const SizedBox(height: 8),
          for (final phone in ContactService.phones)
            _ContactRow(
              icon: Icons.phone_outlined,
              text: phone,
              onTap: () => openContact(context, ContactService.phoneUri(phone)),
            ),
          _ContactRow(
            icon: Icons.chat_bubble_outline,
            text: 'Написать в WhatsApp',
            onTap: () => openWhatsApp(context),
          ),
          const _ContactRow(
            icon: Icons.location_on_outlined,
            text: ContactService.address,
          ),
          const SizedBox(height: 20),
          Image.asset(
            'assets/images/logo_full_white.png',
            height: 56,
            semanticLabel: 'Логотип NovaSteel',
          ),
          const SizedBox(height: 12),
          const Text(
            '© 2026 ${ContactService.company}',
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({required this.icon, required this.text, this.onTap});

  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
