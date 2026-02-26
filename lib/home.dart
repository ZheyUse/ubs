import 'package:flutter/material.dart';
import 'screens/home/home_screen.dart';
import 'screens/accounts/accounts_screen.dart';
import 'screens/banking_services/banking_services_screen.dart';
import 'screens/milestones/milestones_screen.dart';
import 'screens/menu/menu_screen.dart';
import 'components/bottom_navbar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    AccountsScreen(),
    BankingServicesScreen(),
    MilestonesScreen(),
    MenuScreen(),
  ];

  void _onTap(int index) => setState(() => _currentIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavBar(currentIndex: _currentIndex, onTap: _onTap),
    );
  }
}
