import 'package:flutter/material.dart';

import '../services/contact_service.dart';

/// Открыть WhatsApp/звонок; если не получилось — показать сообщение.
Future<void> openContact(BuildContext context, Uri uri) async {
  final messenger = ScaffoldMessenger.of(context);
  final opened = await ContactService.open(uri);
  if (!opened) {
    messenger.showSnackBar(
      const SnackBar(content: Text('Не удалось открыть приложение')),
    );
  }
}

/// Открыть чат WhatsApp с готовым текстом.
Future<void> openWhatsApp(BuildContext context, [String message = '']) =>
    openContact(context, ContactService.whatsappUri(message));
