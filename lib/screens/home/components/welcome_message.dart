import 'package:flutter/material.dart';

class WelcomeMessage extends StatelessWidget {
  final String name;
  const WelcomeMessage({super.key, this.name = 'John'});

  @override
  Widget build(BuildContext context) {
    final baseStyle = Theme.of(context).textTheme.titleLarge;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome, $name',
          style: baseStyle?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 22,
              ) ??
              const TextStyle(fontWeight: FontWeight.w600, fontSize: 22),
        ),
      ],
    );
  }
}
