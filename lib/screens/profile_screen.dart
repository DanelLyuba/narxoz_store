import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../blocs/auth/auth_cubit.dart';
import '../blocs/theme/theme_cubit.dart';
import '../services/contact_service.dart';
import '../widgets/contact_actions.dart';

/// Профиль: вход, тема и контакты компании.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
    final auth = context.watch<AuthCubit>().state;

    return Scaffold(
      appBar: AppBar(title: const Text('Профиль')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          switch (auth) {
            AuthLoggedIn(:final session) => ListTile(
                leading: CircleAvatar(
                  child: Text(
                    session.username.isEmpty
                        ? '?'
                        : session.username[0].toUpperCase(),
                  ),
                ),
                title: Text(
                  session.displayName.isEmpty
                      ? session.username
                      : session.displayName,
                ),
                subtitle: Text('@${session.username} · токен в Keystore'),
                trailing: TextButton(
                  onPressed: () => context.read<AuthCubit>().logout(),
                  child: const Text('Выйти'),
                ),
              ),
            AuthLoggedOut() => ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text('Вы не вошли'),
                subtitle: const Text('Войдите — имя добавится к заявкам'),
                trailing: FilledButton.tonal(
                  onPressed: () => context.push('/login'),
                  child: const Text('Войти'),
                ),
              ),
            AuthUnknown() || AuthLoading() => const ListTile(
                leading: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                title: Text('Проверяем вход…'),
              ),
          },
          const Divider(),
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Image.asset(
              Theme.of(context).brightness == Brightness.dark
                  ? 'assets/images/logo_full_white.png'
                  : 'assets/images/logo_full.png',
              height: 96,
              semanticLabel: 'Логотип NovaSteel',
            ),
          ),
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
