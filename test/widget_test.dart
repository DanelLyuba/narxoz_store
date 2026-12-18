import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:narxoz_store/app.dart';
import 'package:narxoz_store/widgets/brand_logo.dart';

import 'helpers/fakes.dart';

void main() {
  testWidgets('Главная как на сайте и каталог товаров', (tester) async {
    await tester.pumpWidget(
      NarxozStoreApp(
        apiService: FakeApiService(),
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
  });
}
