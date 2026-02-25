import 'package:flutter/material.dart';
import '../widgets/service_card.dart';
import '../screens/service_detail_screen.dart';

/// Services Grid Section with 6 service cards
class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Services',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.6,
            children: [
              ServiceCard(
                icon: Icons.show_chart,
                title: 'Credit Score',
                description: 'Check your score',
                color: Colors.deepPurple,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ServiceDetailScreen(
                        type: ServiceTypes.creditScore,
                      ),
                    ),
                  );
                },
              ),
              ServiceCard(
                icon: Icons.card_giftcard,
                title: 'Refer & Earn',
                description: 'Invite friends',
                color: Colors.green,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ServiceDetailScreen(
                        type: ServiceTypes.referEarn,
                      ),
                    ),
                  );
                },
              ),
              ServiceCard(
                icon: Icons.savings,
                title: 'Save in Gold',
                description: 'Start investing',
                color: Colors.amber,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ServiceDetailScreen(
                        type: ServiceTypes.saveGold,
                      ),
                    ),
                  );
                },
              ),
              ServiceCard(
                icon: Icons.call_received,
                title: 'Receive Money',
                description: 'Show QR code',
                color: Colors.blue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ServiceDetailScreen(
                        type: ServiceTypes.receiveMoney,
                      ),
                    ),
                  );
                },
              ),
              ServiceCard(
                icon: Icons.local_offer,
                title: 'Cashback & Offers',
                description: 'View all offers',
                color: Colors.red,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ServiceDetailScreen(
                        type: ServiceTypes.cashbackOffers,
                      ),
                    ),
                  );
                },
              ),
              ServiceCard(
                icon: Icons.history,
                title: 'Transaction History',
                description: 'View all transactions',
                color: Colors.teal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ServiceDetailScreen(
                        type: ServiceTypes.transactionHistory,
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
