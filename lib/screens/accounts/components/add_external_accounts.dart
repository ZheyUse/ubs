import 'package:flutter/material.dart';

class AddExternalAccounts extends StatelessWidget {
  const AddExternalAccounts({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Row(
        children: const [
          Icon(Icons.add, color: Color(0xFF0077B6)),
          SizedBox(width: 8),
          Text('Add external accounts', style: TextStyle(color: Color(0xFF0077B6), fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
