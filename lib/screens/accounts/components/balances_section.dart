import 'package:flutter/material.dart';

class BalancesSection extends StatefulWidget {
  const BalancesSection({super.key});

  @override
  State<BalancesSection> createState() => _BalancesSectionState();
}

class _BalancesSectionState extends State<BalancesSection> {
  bool expanded = true;

  final List<Map<String, String>> _accounts = List.generate(
    6,
    (i) => {
      'id': 'BF ${90000 + i}',
      'amount': i == 2 ? r'$17,082.76' : (i == 4 ? r'$2,082.00' : r'$0.00')
    },
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Accounts Not in Group', style: TextStyle(color: Color(0xFF0077B6), fontWeight: FontWeight.w600)),
                SizedBox(height: 6),
                Text(r'$28,612,158.20', style: TextStyle(fontWeight: FontWeight.w700)),
              ],
            ),
            // rotate the arrow when toggled
                IconButton(
                  onPressed: () => setState(() => expanded = !expanded),
                  icon: AnimatedRotation(
                    turns: expanded ? 0.5 : 0.0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF1C1C1C)),
                  ),
                )
          ],
        ),

            // vertical expand/collapse using AnimatedSize and ClipRect
            ClipRect(
              child: AnimatedSize(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                child: ConstrainedBox(
                  constraints: expanded ? const BoxConstraints() : const BoxConstraints(maxHeight: 0),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: _buildList(),
                  ),
                ),
              ),
            ),
      ],
    );
  }

  Widget _buildList() {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Column(
        children: _accounts.map((a) {
          return ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(a['id']!, style: const TextStyle(color: Color(0xFF0077B6))),
            trailing: Text(a['amount']!),
          );
        }).toList(),
      ),
    );
  }
}
