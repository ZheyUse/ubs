import 'package:flutter/material.dart';
import 'net_header.dart';
import 'net_balance.dart';
import 'total_assets.dart';
import 'total_liabilities.dart';
import 'net_footer.dart';

class NetBalanceSection extends StatelessWidget {
  const NetBalanceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.04), blurRadius: 8)],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NetHeader(),
            const SizedBox(height: 12),
            const NetBalance(),
            const SizedBox(height: 12),
            const Divider(),
            const TotalAssets(),
            const SizedBox(height: 12),
            const Divider(),
            const TotalLiabilities(),
            const SizedBox(height: 12),
            const NetFooter(),
          ],
        ),
      ),
    );
  }
}
