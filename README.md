# NovaSteel — мобильный каталог 🍽️

Мобильное приложение-магазин NovaSteel (Алматы): мойки, столы, стеллажи
и сушилки из нержавеющей стали для профессиональной кухни.
Финальный проект по мобильной разработке на **Flutter**.

Дизайн повторяет стиль сайта компании: тёмно-синий цвет, белый фон,
прямые углы, тонкие рамки, логотип «NS».

## Возможности
- Главная как на сайте nova-steel.kz: первый экран, «Что мы делаем», «Почему NovaSteel», «Как заказать», контакты
- Реальный каталог NovaSteel: 13 моделей, характеристики, фото и прайс по размерам
- Выбор размера (длина × ширина/глубина, глубина чаши): цена меняется сразу
- Кнопки WhatsApp и звонка (url_launcher); заказ из корзины уходит менеджеру в WhatsApp
- Поиск понимает латиницу и неправильную раскладку («vjqrf» → «мойка»)
- Каталог из облачного REST API (MockAPI.io) с тремя состояниями: загрузка → список → ошибка с кнопкой «Повторить»
- Поиск по названию и категории с debounce (400 мс)
- Обновление каталога жестом pull-to-refresh
- Экран товара: карусель фото (PageView) и Hero-анимация картинки
- Корзина с живым бейджем на всех экранах; сохраняется на диск и переживает перезапуск
- Тёмная/светлая тема, загружается до `runApp()`
- Вход клиента (REST, JWT-токен), токен хранится в **flutter_secure_storage** (Android Keystore / iOS Keychain)
- Deep link `narxoz://store/product/<id>`
- Логотип NovaSteel в шапке, профиле и подвале; иконка приложения и заставка из логотипа (flutter_launcher_icons, flutter_native_splash)

## Стек
| Задача | Пакет |
|---|---|
| Состояние | `flutter_bloc` (Cubit) |
| Сеть | `dio` |
| WhatsApp, звонки | `url_launcher` |
| Навигация, deep links | `go_router` |
| Локальное хранилище | `shared_preferences` + `jsonEncode` |
| Защищённое хранилище | `flutter_secure_storage` |
| Иконка и заставка | `flutter_launcher_icons`, `flutter_native_splash` |

## Структура проекта
```
lib/
├── main.dart          # Чтение темы и хранилища ДО runApp()
├── app.dart           # Глобальный store: MultiBlocProvider
├── models/            # Product, CartItem, AuthSession
├── blocs/             # Cubit'ы (аналог providers/): products, cart, theme, auth
├── services/          # ApiService, AuthService, StorageService, SecureStorageService
├── screens/           # Каталог, товар, корзина, профиль, вход
├── widgets/           # Карточка, карусель, бейдж корзины, ошибка…
├── router/            # GoRouter и deep links
├── theme/             # Фирменные цвета, светлая и тёмная тема
└── utils/             # Debouncer, форматирование цены
test/                  # Unit- и widget-тесты
api/products.json      # Данные каталога для MockAPI
```

## Где что реализовано (для проверки)
| Требование | Файл |
|---|---|
| Глобальный store | `lib/app.dart`, `lib/blocs/` |
| Синхронизация экранов (бейдж) | `lib/widgets/cart_badge.dart` |
| `context.watch` в build / `context.read` в нажатиях | `lib/screens/home_screen.dart`, `lib/widgets/cart_item_tile.dart` |
| Типобезопасный `fromJson` | `lib/models/product.dart` |
| Loading → Success → Error + Retry | `lib/screens/home_screen.dart`, `lib/widgets/error_view.dart` |
| Hero + PageView + Pull-to-Refresh | `lib/widgets/product_card.dart`, `lib/widgets/image_carousel.dart`, `lib/screens/home_screen.dart` |
| Тема до `runApp()` | `lib/main.dart`, `lib/blocs/theme/theme_cubit.dart` |
| Корзина на диске | `lib/services/storage_service.dart`, `lib/blocs/cart/cart_cubit.dart` (`onChange`) |
| Secure storage | `lib/services/secure_storage_service.dart` |
| Deep link | `lib/router/app_router.dart`, `android/app/src/main/AndroidManifest.xml`, `ios/Runner/Info.plist` |
| Debounce | `lib/utils/debouncer.dart` |
| Выбор размера и цена | `lib/widgets/size_selector.dart`, `lib/models/product_size.dart` |
| WhatsApp / звонок | `lib/services/contact_service.dart`, `lib/screens/cart_screen.dart` |

## Запуск
1. Создайте проект на [mockapi.io](https://mockapi.io), ресурс `products`, вставьте данные из `api/products.json`.
2. Укажите адрес проекта в `lib/services/api_service.dart` (`baseUrl`).
3. Запустите:
```bash
flutter pub get
flutter run
```

**Демо-аккаунт для входа:** `emilys` / `emilyspass` (кнопка «Заполнить демо-аккаунт» на экране входа).

## Проверка
```bash
flutter analyze
flutter test
```

**Deep link** (приложение установлено на эмуляторе):
```bash
adb shell am start -a android.intent.action.VIEW -d "narxoz://store/product/3" kz.narxoz.narxoz_store
```

iOS Simulator:
```bash
xcrun simctl openurl booted "narxoz://store/product/3"
```

**Тест «убить приложение и открыть снова»:** добавьте товары в корзину и включите тёмную тему,
смахните приложение из списка недавних, откройте снова. Корзина и тема на месте.
