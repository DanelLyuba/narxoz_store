# NovaSteel — мобильный каталог 🍽️

Мобильное приложение-магазин NovaSteel (Алматы): мойки, столы, стеллажи
и сушилки из нержавеющей стали для профессиональной кухни.
Финальный проект по мобильной разработке на Flutter.

## Стек
Flutter · flutter_bloc · dio · go_router · url_launcher · shared_preferences · flutter_secure_storage

## Структура проекта
```
lib/
├── models/    # Модели данных (Product, CartItem)
├── blocs/     # Cubit'ы — глобальное состояние (аналог providers/)
├── services/  # Работа с API и хранилищем
├── screens/   # Экраны
├── widgets/   # Переиспользуемые виджеты
├── router/    # Навигация GoRouter и deep links
├── theme/     # Фирменные цвета и тема
└── utils/     # Вспомогательные классы
```

## Запуск
```bash
flutter pub get
flutter run
```
