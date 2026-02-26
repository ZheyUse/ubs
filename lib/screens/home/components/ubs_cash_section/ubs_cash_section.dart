import 'package:flutter/material.dart';
import 'ubs_cash_header.dart';

class UbsCashSection extends StatelessWidget {
  const UbsCashSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.03), blurRadius: 6)],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            UbsCashHeader(),
            SizedBox(height: 12),
            Text('4 of 4 accounts selected', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
