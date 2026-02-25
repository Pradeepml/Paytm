import 'package:flutter/material.dart';
import '../widgets/header_widget.dart';
import '../widgets/upi_transfer_section.dart';
import '../widgets/recharge_section.dart';
import '../widgets/services_section.dart';
import '../widgets/scan_qr_button.dart';

/// Home Screen - Main payment app page
/// Contains all sections: Header, UPI Transfer, Recharge, Services
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 250, 250), //greay
      body: SafeArea(
        child: Column(
          children: [
            // Header Section
            const HeaderWidget(),

            // Scrollable Content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 80), //80
                children: const [
                  SizedBox(height: 20),

                  // UPI Money Transfer Section
                  UpiTransferSection(),

                  SizedBox(height: 24),

                  // Recharge & Bills Section
                  RechargeSection(),

                  SizedBox(height: 24), //24

                  // Services Grid Section
                  ServicesSection(),

                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),

      // Floating Action Button
      floatingActionButton: const ScanQrButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
