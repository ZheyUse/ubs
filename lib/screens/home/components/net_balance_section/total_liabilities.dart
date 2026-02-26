import 'package:flutter/material.dart';

class TotalLiabilities extends StatelessWidget {
  const TotalLiabilities({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Total Liabilities', style: TextStyle(fontWeight: FontWeight.w600)),
                Row(
              children: const [
                Text('\$500,000.52', style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(width: 8),
                Icon(Icons.chevron_right, color: Color(0xFFE60000), size: 18),
              ],
            ),
          ],
        ),
        SizedBox(height: 6),
        Text('UBS Liabilities', style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
