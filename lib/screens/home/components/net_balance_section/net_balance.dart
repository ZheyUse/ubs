import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class NetBalance extends StatelessWidget {
  const NetBalance({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '\$2,618,906.75',
          style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Color(0xFF1C1C1C)),
        ),
        const SizedBox(height: 8),
        RichText(
          text: TextSpan(
            style: const TextStyle(color: Colors.grey, fontSize: 13),
            children: [
              const TextSpan(text: 'Includes UBS Financial Services and UBS Bank USA accounts. '),
              TextSpan(
                text: 'Learn more',
                style: const TextStyle(color: Colors.blue),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Learn more tapped')));
                  },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
