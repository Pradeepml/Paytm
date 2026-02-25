import 'package:flutter/material.dart';
import '../screens/qr_scanner_screen.dart';

/// Floating Scan QR button at the bottom center
class ScanQrButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const ScanQrButton({super.key, this.onPressed});

  void _openScanner(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const QrScannerScreen()),
    );

    if (result != null && context.mounted) {
      // Handle the scanned result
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
    return SizedBox(
      width: 160,
      height: 56,
      child: FloatingActionButton.extended(
        onPressed: () => _openScanner(context),
        backgroundColor:  const Color(0xFF0D47A1),
        elevation: 4,
        icon: const Icon(Icons.qr_code_scanner, color: Colors.white, size: 28),
        label: const Text(
          'Scan QR',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
