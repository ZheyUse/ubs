import 'package:flutter/material.dart';

class AccountTopSection extends StatelessWidget {
  const AccountTopSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 6),
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                'Balances',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              SizedBox(width: 6),
              Icon(Icons.keyboard_arrow_down, size: 20, color: Color(0xFF1C1C1C)),
            ],
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
