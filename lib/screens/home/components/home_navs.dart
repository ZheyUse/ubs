import 'package:flutter/material.dart';

class HomeNavs extends StatelessWidget {
  const HomeNavs({super.key});

  Widget _navCard(IconData icon, String label) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
        boxShadow: [const BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.03), blurRadius: 4)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(label,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: Color(0xFF1C1C1C))),
          ),
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(7),
              boxShadow: [const BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.03), blurRadius: 3)],
            ),
            child: Icon(icon, color: const Color(0xFFE60000), size: 16),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _navCard(Icons.account_balance_wallet, 'Deposit'),
          _navCard(Icons.swap_horiz, 'Transfer'),
          _navCard(Icons.pie_chart_outline, 'Holdings'),
        ],
      ),
    );
  }
}
