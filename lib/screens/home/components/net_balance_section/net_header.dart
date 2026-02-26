import 'package:flutter/material.dart';

class NetHeader extends StatefulWidget {
  const NetHeader({super.key});

  @override
  State<NetHeader> createState() => _NetHeaderState();
}

class _NetHeaderState extends State<NetHeader> {
  int _selected = 0; // 0 = UBS, 1 = ALL

  void _setSelected(int idx) {
    if (_selected == idx) return;
    setState(() {
      _selected = idx;
    });
  }

  @override
  Widget build(BuildContext context) {
    const double toggleWidth = 140;
    const double toggleHeight = 36;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Net Balance', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 4),
            Text('Updated: Today, 12:00 a.m. ET', style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
        // Animated toggle
        Container(
          width: toggleWidth,
          height: toggleHeight,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(toggleHeight / 2),
          ),
          child: Stack(
            children: [
              // sliding selector
              AnimatedAlign(
                alignment: _selected == 0 ? Alignment.centerLeft : Alignment.centerRight,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeInOut,
                child: Container(
                  width: (toggleWidth - 8) / 2,
                  height: toggleHeight - 8,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1C1C1C),
                    borderRadius: BorderRadius.circular((toggleHeight - 8) / 2),
                  ),
                ),
              ),
              // labels
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _setSelected(0),
                      behavior: HitTestBehavior.opaque,
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            color: _selected == 0 ? Colors.white : const Color(0xFF1C1C1C),
                            fontWeight: FontWeight.w600,
                          ),
                          child: const Text('UBS'),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _setSelected(1),
                      behavior: HitTestBehavior.opaque,
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            color: _selected == 1 ? Colors.white : const Color(0xFF1C1C1C),
                            fontWeight: FontWeight.w600,
                          ),
                          child: const Text('ALL'),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        )
      ],
    );
  }
}
