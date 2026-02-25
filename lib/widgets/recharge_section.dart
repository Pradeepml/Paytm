import 'package:flutter/material.dart';
import '../widgets/recharge_card.dart';
import '../screens/recharge_bill_screen.dart';
import '../screens/services_catalog_screen.dart';

/// Recharge & Bills Section with horizontal scrollable cards
class RechargeSection extends StatelessWidget {
  const RechargeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recharge & Bills',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ServicesCatalogScreen(),
                    ),
                  );
                },
                child: const Text('View More'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              RechargeCard(
                icon: Icons.phone_android,
                title: 'Mobile Recharge',
                color: Colors.purple,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RechargeBillScreen(
                        title: 'Mobile Recharge',
                        icon: Icons.phone_android,
                        color: Colors.purple,
                        type: 'mobile',
                      ),
                    ),
                  );
                },
              ),
              RechargeCard(
                icon: Icons.toll,
                title: 'FASTag Recharge',
                color: Colors.indigo,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RechargeBillScreen(
                        title: 'FASTag Recharge',
                        icon: Icons.toll,
                        color: Colors.indigo,
                        type: 'fastag',
                      ),
                    ),
                  );
                },
              ),
              RechargeCard(
                icon: Icons.lightbulb_outline,
                title: 'Electricity Bill',
                color: Colors.amber,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RechargeBillScreen(
                        title: 'Electricity Bill',
                        icon: Icons.lightbulb_outline,
                        color: Colors.amber,
                        type: 'electricity',
                      ),
                    ),
                  );
                },
              ),
              RechargeCard(
                icon: Icons.credit_card,
                title: 'Loan EMI',
                color: Colors.red,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RechargeBillScreen(
                        title: 'Loan EMI',
                        icon: Icons.credit_card,
                        color: Colors.red,
                        type: 'loan',
                      ),
                    ),
                  );
                },
              ),
              RechargeCard(
                icon: Icons.tv,
                title: 'DTH Recharge',
                color: Colors.teal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RechargeBillScreen(
                        title: 'DTH Recharge',
                        icon: Icons.tv,
                        color: Colors.teal,
                        type: 'dth',
                      ),
                    ),
                  );
                },
              ),
              RechargeCard(
                icon: Icons.credit_score,
                title: 'Credit Card',
                color: Colors.pink,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RechargeBillScreen(
                        title: 'Credit Card',
                        icon: Icons.credit_score,
                        color: Colors.pink,
                        type: 'credit_card',
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
