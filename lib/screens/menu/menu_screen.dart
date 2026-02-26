import 'package:flutter/material.dart';
import 'components/menu_top_section.dart';
import 'components/user_info_section.dart';
import 'components/phone_section.dart';
import 'components/email_section.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                MenuTopSection(),
                SizedBox(height: 24),
                UserInfoSection(),
                SizedBox(height: 20),
                PhoneSection(),
                SizedBox(height: 20),
                EmailSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
