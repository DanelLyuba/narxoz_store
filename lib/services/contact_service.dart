import 'package:url_launcher/url_launcher.dart';

/// Контакты NovaSteel (как на сайте nova-steel.kz): WhatsApp, телефоны, адрес.
class ContactService {
  ContactService._();

  static const whatsappNumber = '77777890070';
  static const phones = ['+7 777 789 00 70', '+7 777 789 00 16'];
  static const address = 'г. Алматы, ул. Казыбаева, 276 А';
  static const company = 'ТОО «NovaSteel»';

  /// Ссылка wa.me с готовым текстом сообщения.
  static Uri whatsappUri([String message = '']) => Uri.parse(
        message.isEmpty
            ? 'https://wa.me/$whatsappNumber'
            : 'https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(message)}',
      );

  static Uri phoneUri(String phone) =>
      Uri(scheme: 'tel', path: phone.replaceAll(' ', ''));

  /// Открывает WhatsApp, браузер или звонилку. false — не получилось.
  static Future<bool> open(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }
}
