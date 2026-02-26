import 'package:flutter/material.dart';

class BankingTopSection extends StatelessWidget {
  const BankingTopSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('At a Glance', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.chevron_right, color: Color(0xFF1C1C1C)),
        )
      ],
    );
  }
}
