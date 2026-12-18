import 'package:flutter_test/flutter_test.dart';
import 'package:narxoz_store/app.dart';
import 'package:narxoz_store/widgets/brand_logo.dart';

void main() {
  testWidgets('Приложение запускается', (tester) async {
    await tester.pumpWidget(const NarxozStoreApp());
    expect(find.byType(BrandLogo), findsOneWidget);
  });
}
