import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SvgPicture.network(
              'https://cdn.brandfetch.io/idfWi_8mFJ/theme/dark/symbol.svg?c=1dxbfHSJFAPEGdCLU4o5B',
              width: 28,
              height: 28,
              placeholderBuilder: (context) => const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'UBS',
              style: TextStyle(
                fontFamily: 'UBSHeadline',
                color: Color(0xFFE60000),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.qr_code, color: Color(0xFF1C1C1C)),
            ),
            Stack(
              alignment: Alignment.topRight,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.mail_outline, color: Color(0xFF1C1C1C)),
                ),
                Positioned(
                  right: 8,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFFE60000),
                      shape: BoxShape.circle,
                    ),
                    child: const Text('6',
                        style: TextStyle(color: Colors.white, fontSize: 10)),
                  ),
                )
              ],
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.account_circle_outlined, color: Color(0xFF1C1C1C)),
            ),
          ],
        ),
      ],
    );
  }
}
