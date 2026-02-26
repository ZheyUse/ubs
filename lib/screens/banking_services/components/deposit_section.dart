import 'package:flutter/material.dart';

class DepositSection extends StatelessWidget {
  const DepositSection({super.key});

  Widget _buildAction(BuildContext context, IconData icon, String title, {String? subtitle}) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, size: 20, color: const Color(0xFF1C1C1C)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(fontSize: 16),
                      softWrap: true,
                      maxLines: 2,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(width: 6),
                    Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                  ],
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: Card(
            color: const Color(0xFFF5F5F5),
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            margin: EdgeInsets.zero,
            child: const Padding(
              padding: EdgeInsets.all(12.0),
              child: Text('Deposit', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            ),
          ),
        ),

        const SizedBox(height: 8),

        // Actions outside the card
        Container(
          color: Colors.white,
          child: Column(
            children: [
                _buildAction(context, Icons.credit_card, 'Deposit Checks'),
                _buildAction(context, Icons.attach_money, 'Direct Deposit'),
                _buildAction(context, Icons.swap_horiz, 'Transfer Funds In'),
                _buildAction(context, Icons.send, 'Receive a Wire', subtitle: 'Instructions'),
                _buildAction(context, Icons.savings, 'Deposit to UBS Core Savings'),
            ],
          ),
        ),
      ],
    );
  }
}
