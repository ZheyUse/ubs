import 'package:flutter/material.dart';

class EmailSection extends StatelessWidget {
  const EmailSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('Email', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        SizedBox(height: 12),
        Text('johndoe@ubs.com', style: TextStyle(fontSize: 14, color: Color(0xFF0A84FF))),
      ],
    );
  }
}
