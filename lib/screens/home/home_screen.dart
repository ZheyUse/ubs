import 'package:flutter/material.dart';
import 'components/header.dart';
import 'components/welcome_message.dart';
import 'components/home_navs.dart';
import 'components/net_balance_section/net_balance_section.dart';
import 'components/ubs_cash_section/ubs_cash_section.dart';

class HomeScreen extends StatelessWidget {
  final String name;
  const HomeScreen({super.key, this.name = 'John'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Header(),
                SizedBox(height: 20),
                WelcomeMessage(),
                SizedBox(height: 16),
                HomeNavs(),
                SizedBox(height: 18),
                NetBalanceSection(),
                SizedBox(height: 16),
                UbsCashSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
