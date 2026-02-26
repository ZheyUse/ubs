import 'package:flutter/material.dart';
import 'components/account_top_section.dart';
import 'components/add_external_accounts.dart';
import 'components/selection_controller_section.dart';
import 'components/value_summary_section.dart';
import 'components/balances_section.dart';

class AccountsScreen extends StatelessWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: AccountTopSection(),
              ),
              const SizedBox(height: 12),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: AddExternalAccounts(),
              ),
              const SizedBox(height: 12),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: SelectionControllerSection(),
              ),
              const SizedBox(height: 12),

              // ValueSummarySection should be full width (edge-to-edge)
              const ValueSummarySection(),

              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: BalancesSection(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

