import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:narxoz_store/app.dart';
import 'package:narxoz_store/services/auth_service.dart';
import 'package:narxoz_store/services/storage_service.dart';
import 'package:narxoz_store/widgets/brand_logo.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/fakes.dart';

void main() {
  testWidgets('Главная как на сайте, карточка открывает товар', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      NarxozStoreApp(
        apiService: FakeApiService(),
        authService: AuthService(),
        storage: StorageService(prefs),
        secureStorage: FakeSecureStorageService(),
        initialThemeMode: ThemeMode.light,
      ),
    );
    // pump вместо pumpAndSettle: картинки из сети в тестах не грузятся.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(BrandLogo), findsOneWidget);
    expect(find.text('Смотреть каталог с ценами →'), findsOneWidget);

    // Каталог ниже первого экрана — прокручиваем к карточке.
    final product = find.text('Мойка односекционная');
    await tester.scrollUntilVisible(
      product,
      300,
      scrollable: find
          .descendant(
            of: find.byType(CustomScrollView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(product, findsOneWidget);

    // Докручиваем карточку целиком в видимую область и нажимаем.
    await tester.ensureVisible(product);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(product);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Размер'), findsOneWidget);
    expect(find.text('Характеристики'), findsOneWidget);
    expect(find.text('Цена за размер 600 × 600 мм, чаша 250 мм'), findsOneWidget);
  });
}
