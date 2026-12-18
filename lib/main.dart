import 'package:flutter/material.dart';

import 'app.dart';
import 'services/api_service.dart';

void main() {
  runApp(NarxozStoreApp(apiService: ApiService()));
}
