import 'package:flutter/material.dart';

class MilestonesScreen extends StatelessWidget {
  const MilestonesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Text('Milestones', style: Theme.of(context).textTheme.titleLarge),
        ),
      ),
    );
  }
}
