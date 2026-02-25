import 'package:flutter/material.dart';
import '../widgets/circular_action_button.dart';
import '../screens/qr_scanner_screen.dart';
import '../screens/balance_history_screen.dart';
import '../screens/send_money_screen.dart';
import '../screens/to_bank_screen.dart';

/// UPI Money Transfer Section with 4 circular action buttons
class UpiTransferSection extends StatelessWidget {
  const UpiTransferSection({super.key});

  void _openScanner(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const QrScannerScreen()),
    );

    if (result != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Scanned: $result'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'UPI Money Transfer',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircularActionButton(
                icon: Icons.qr_code_scanner,
                label: 'Scan\n& Pay',
                color: const Color(0xFF0D47A1),
                onTap: () => _openScanner(context),
              ),
              CircularActionButton(
                icon: Icons.person_add_alt_1,
                label: 'To Mobile /\nContact',
                color: const Color(0xFF0D47A1),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SendMoneyScreen(),
                    ),
                  );
                },
              ),
              CircularActionButton(
                icon: Icons.account_balance,
                label: 'To Bank &\nSelf A/c',
                color: const Color(0xFF0D47A1),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ToBankScreen(),
                    ),
                  );
                },
              ),
              CircularActionButton(
                icon: Icons.history,
                label: 'Balance &\nHistory',
                color: const Color(0xFF0D47A1),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BalanceHistoryScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
