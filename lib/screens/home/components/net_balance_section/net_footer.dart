import 'package:flutter/material.dart';

class NetFooter extends StatelessWidget {
  const NetFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: const [
            Icon(Icons.add, color: Color(0xFFE60000)),
            SizedBox(width: 8),
            Text('Add External Account', style: TextStyle(color: Color(0xFF1C1C1C), fontWeight: FontWeight.w600)),
          ],
        ),
        TextButton(
          onPressed: () {},
          child: Row(
            children: const [
              Text('Go to Balances', style: TextStyle(color: Color(0xFF1C1C1C))),
              SizedBox(width: 6),
              Icon(Icons.chevron_right, size: 18, color: Color(0xFF1C1C1C)),
            ],
          ),
        )
      ],
    );
  }
}
