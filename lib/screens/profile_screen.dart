import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/theme/theme_cubit.dart';
import '../services/contact_service.dart';
import '../widgets/contact_actions.dart';

/// Профиль: вход, тема и контакты компании.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;

    return Scaffold(
      appBar: AppBar(title: const Text('Профиль')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Тёмная тема'),
            subtitle: const Text('Сохраняется после перезапуска'),
            value: themeMode == ThemeMode.dark,
            onChanged: (value) => context.read<ThemeCubit>().toggle(),
          ),
          const Divider(),
          const ListTile(
            title: Text('Контакты NovaSteel'),
            subtitle: Text(ContactService.address),
          ),
          for (final phone in ContactService.phones)
            ListTile(
              leading: const Icon(Icons.phone_outlined),
              title: Text(phone),
              onTap: () => openContact(context, ContactService.phoneUri(phone)),
            ),
          ListTile(
            leading: const Icon(Icons.chat_bubble_outline),
            title: const Text('Написать в WhatsApp'),
            onTap: () => openWhatsApp(context),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('NovaSteel'),
            subtitle: Text(
              'Оборудование для профкухни из нержавеющей стали. '
              'Свой цех в Алматы, доставка по Казахстану.',
            ),
          ),
        ],
      ),
    );
  }
}
