import 'package:flutter/material.dart';

class PhoneSection extends StatelessWidget {
  const PhoneSection({super.key});

  Widget _numberRow(String label, String number) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
        const SizedBox(height: 6),
        Text(number, style: const TextStyle(fontSize: 14, color: Color(0xFF0A84FF))),
        const SizedBox(height: 12),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Phone', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          _numberRow('DIRECT', '(212) 555-5555'),
          _numberRow('TOLL FREE', '(800) 555-5555'),
          const Divider(color: Color(0xFFEEEEEE), height: 1, thickness: 1),
        ],
      ),
    );
  }
}
