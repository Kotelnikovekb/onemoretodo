import 'package:flutter/material.dart';

class IntroContainer extends StatelessWidget {
  final VoidCallback onContinue;

  const IntroContainer({super.key, required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/png/intro.png'),
        const SizedBox(height: 16),
        Text(
          'Задачник',
          style: Theme.of(context).textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Тестовое приложение для вакансии',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 24),
        ElevatedButton(onPressed: onContinue, child: Text('Продолжить')),
      ],
    );
  }
}
