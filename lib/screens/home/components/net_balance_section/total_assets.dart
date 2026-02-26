import 'package:flutter/material.dart';

class TotalAssets extends StatelessWidget {
  const TotalAssets({super.key});

  Widget _row(String title, String amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Color(0xFF1C1C1C))),
          Text(amount, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _row('Total Assets', '\$3,068,907.27'),
        const SizedBox(height: 6),
        _row('UBS Financial Services', '\$3,018,406.31'),
        _row('UBS Bank USA', '\$50,500.96'),
      ],
    );
  }
}
