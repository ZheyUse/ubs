import 'package:flutter/material.dart';

class MenuTopSection extends StatelessWidget {
  const MenuTopSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFEEEEEE), width: 1)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 20),
            onPressed: () => Navigator.maybePop(context),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Your Financial Advisors',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.maybePop(context),
            child: const Text('Close', style: TextStyle(color: Color(0xFF0A84FF))),
          ),
        ],
      ),
    );
  }
}
