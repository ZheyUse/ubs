import 'package:flutter/material.dart';

class ValueSummarySection extends StatelessWidget {
  const ValueSummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Investment Accounts', style: TextStyle(color: Color(0xFF0077B6), fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left column: TOTAL VALUE
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('TOTAL VALUE', style: TextStyle(fontSize: 12, color: Colors.black54)),
                      SizedBox(height: 4),
                      Text(r'$28,612,158.20', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1C1C1C))),
                    ],
                  ),
                ),

                // Right column: CHANGE IN VALUE (left-aligned)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('CHANGE IN VALUE', style: TextStyle(fontSize: 12, color: Colors.black54)),
                      SizedBox(height: 4),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('-\$215,822.57', style: TextStyle(fontSize: 14, color: Color(0xFF1C1C1C), fontWeight: FontWeight.w700)),
                          SizedBox(width: 6),
                          Text('-0.75%', style: TextStyle(fontSize: 13, color: Color(0xFFE60000))),
                          SizedBox(width: 6),
                          Icon(Icons.arrow_drop_down, color: Color(0xFFE60000)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
