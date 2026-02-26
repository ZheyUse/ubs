import 'package:flutter/material.dart';
import 'components/banking_top_section.dart';
import 'components/deposit_section.dart';
import 'components/pay_and_transfer_section.dart';

class BankingServicesScreen extends StatelessWidget {
  const BankingServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: BankingTopSection(),
              ),
              // Deposit and Pay&Transfer cards should be full-width
              const DepositSection(),
              const SizedBox(height: 12),
              const PayAndTransferSection(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

