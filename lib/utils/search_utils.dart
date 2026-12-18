/// Помощники для поиска: исправление раскладки клавиатуры.
library;

const _latin = "qwertyuiop[]asdfghjkl;'zxcvbnm,.`";
const _cyrillic = 'йцукенгшщзхъфывапролджэячсмитьбюё';

/// Текст, набранный не в той раскладке: «vjqrf» → «мойка».
String fixKeyboardLayout(String text) {
  final buffer = StringBuffer();
  for (final char in text.toLowerCase().split('')) {
    final index = _latin.indexOf(char);
    buffer.write(index == -1 ? char : _cyrillic[index]);
  }
  return buffer.toString();
}

/// Варианты запроса: как ввели и с исправленной раскладкой.
List<String> searchVariants(String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return const [];
  final fixed = fixKeyboardLayout(q);
  return fixed == q ? [q] : [q, fixed];
}
