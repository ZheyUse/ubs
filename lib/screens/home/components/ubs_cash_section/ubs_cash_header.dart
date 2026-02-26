import 'package:flutter/material.dart';

class UbsCashHeader extends StatelessWidget {
  const UbsCashHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('UBS Cash', style: TextStyle(fontWeight: FontWeight.w600)),
        Row(
          children: const [
            Icon(Icons.settings, color: Color(0xFFE60000), size: 20),
            SizedBox(width: 8),
            Text('View/Edit', style: TextStyle(color: Color(0xFF1C1C1C))),
          ],
        )
      ],
    );
  }
}
