import 'package:flutter/material.dart';

class PayAndTransferSection extends StatelessWidget {
  const PayAndTransferSection({super.key});

  Widget _buildAction(BuildContext context, IconData icon, String title) {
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
            Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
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
              child: Text('Pay & Transfer', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            ),
          ),
        ),

        const SizedBox(height: 8),

        Container(
          color: Colors.white,
          child: Column(
            children: [
              _buildAction(context, Icons.swap_horiz, 'Transfer Funds'),
              _buildAction(context, Icons.receipt_long, 'Pay a Bill'),
              _buildAction(context, Icons.credit_card, 'Pay UBS Credit Card or Line'),
            ],
          ),
        ),
      ],
    );
  }
}
