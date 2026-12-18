import 'dart:async';

import 'package:flutter/foundation.dart';

/// Откладывает действие, пока пользователь не перестанет печатать.
/// Каждый новый вызов run() отменяет предыдущий таймер.
class Debouncer {
  Debouncer({this.delay = const Duration(milliseconds: 400)});

  final Duration delay;
  Timer? _timer;

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  void dispose() => _timer?.cancel();
}
