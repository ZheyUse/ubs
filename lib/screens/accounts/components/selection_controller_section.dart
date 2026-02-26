import 'package:flutter/material.dart';

class SelectionControllerSection extends StatefulWidget {
  const SelectionControllerSection({super.key});

  @override
  State<SelectionControllerSection> createState() => _SelectionControllerSectionState();
}

class _SelectionControllerSectionState extends State<SelectionControllerSection> {
  bool showUbs = true;
  String dayMode = 'INTRADAY';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Toggle UBS / ALL - full width pill with sliding selector
        Container(
          width: double.infinity,
          height: 44,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: LayoutBuilder(builder: (context, constraints) {
            final segmentWidth = constraints.maxWidth / 2;
            final segmentHeight = constraints.maxHeight;
            return Stack(
              children: [
                // sliding selector (darker grey so label remains visible)
                AnimatedAlign(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeInOut,
                  alignment: showUbs ? Alignment.centerLeft : Alignment.centerRight,
                  child: Container(
                    width: segmentWidth - 8,
                    height: segmentHeight,
                    decoration: BoxDecoration(color: const Color(0xFF808080), borderRadius: BorderRadius.circular(6)),
                  ),
                ),
                Row(
                  children: [
                    SizedBox(
                      width: segmentWidth,
                      height: segmentHeight,
                      child: GestureDetector(
                        onTap: () => setState(() => showUbs = true),
                        child: Container(
                          alignment: Alignment.center,
                          child: Text('UBS', style: TextStyle(color: showUbs ? Colors.white : const Color(0xFF1C1C1C), fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: segmentWidth,
                      height: segmentHeight,
                      child: GestureDetector(
                        onTap: () => setState(() => showUbs = false),
                        child: Container(
                          alignment: Alignment.center,
                          child: Text('All', style: TextStyle(color: !showUbs ? Colors.white : const Color(0xFF1C1C1C), fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          }),
        ),

        const SizedBox(height: 12),
        // Radio buttons
        Row(
          children: [
            Row(
              children: [
                Radio<String>(
                  value: 'INTRADAY',
                  groupValue: dayMode,
                  onChanged: (v) => setState(() => dayMode = v!),
                  visualDensity: VisualDensity.compact,
                  activeColor: const Color(0xFF1C1C1C),
                ),
                const Text('INTRADAY', style: TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
            const SizedBox(width: 12),
            Row(
              children: [
                Radio<String>(
                  value: 'PRIOR_DAY',
                  groupValue: dayMode,
                  onChanged: (v) => setState(() => dayMode = v!),
                  visualDensity: VisualDensity.compact,
                  activeColor: const Color(0xFF1C1C1C),
                ),
                const Text('PRIOR DAY', style: TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ],
        ),

        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('UPDATED 6/16/2022 1:33 PM ET', style: TextStyle(fontSize: 12, color: Colors.black54)),
            Icon(Icons.info_outline, size: 18, color: Colors.black45),
          ],
        ),
      ],
    );
  }
}
