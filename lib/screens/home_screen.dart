import 'package:flutter/material.dart';

import '../widgets/brand_logo.dart';

/// Главный экран. Пока заглушка — каталог появится на шаге 3.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const BrandLogo()),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Каталог оборудования из нержавеющей стали скоро появится',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
