import 'package:flutter/material.dart';
import '../screens/recharge_bill_screen.dart';
import '../screens/service_detail_screen.dart';
import '../screens/to_bank_screen.dart';
import '../screens/balance_history_screen.dart';

class ServicesCatalogScreen extends StatelessWidget {
  const ServicesCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.grey[50],
        foregroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          'All Services',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          _SearchBar(),
          const SizedBox(height: 12),
          _QuickActionsRow(
            actions: const [
              _QuickAction(icon: Icons.shopping_bag, label: 'My Orders'),
              _QuickAction(icon: Icons.support_agent, label: 'Help & Support'),
              _QuickAction(icon: Icons.menu_book, label: 'Paytm Guide'),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Popular Services',
            items: const [
              _ServiceItem(icon: Icons.directions_subway, label: 'Metro'),
              _ServiceItem(icon: Icons.train, label: 'Train Tickets'),
              _ServiceItem(icon: Icons.local_offer, label: 'Cashback & Offers'),
              _ServiceItem(icon: Icons.directions_bus, label: 'Bus Tickets'),
              _ServiceItem(icon: Icons.savings, label: 'Save in Gold'),
              _ServiceItem(icon: Icons.autorenew, label: 'Auto UPI Payments'),
              _ServiceItem(icon: Icons.flight, label: 'Flights'),
              _ServiceItem(icon: Icons.movie, label: 'Movie Tickets'),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Recharge & Bill Payments',
            items: const [
              _ServiceItem(icon: Icons.phone_android, label: 'Mobile Recharge'),
              _ServiceItem(icon: Icons.toll, label: 'FASTag Recharge'),
              _ServiceItem(
                icon: Icons.lightbulb_outline,
                label: 'Electricity Bill',
              ),
              _ServiceItem(icon: Icons.security, label: 'Insurance / LIC'),
              _ServiceItem(icon: Icons.tv, label: 'DTH Recharge'),
              _ServiceItem(
                icon: Icons.propane_tank,
                label: 'Book Gas Cylinder',
              ),
              _ServiceItem(icon: Icons.credit_card, label: 'Loan EMI Payment'),
              _ServiceItem(
                icon: Icons.receipt_long,
                label: 'All Bill Payments',
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Travel & Tickets',
            items: const [
              _ServiceItem(icon: Icons.flight, label: 'Flight'),
              _ServiceItem(icon: Icons.directions_bus, label: 'Bus'),
              _ServiceItem(icon: Icons.train, label: 'Train'),
              _ServiceItem(icon: Icons.hotel, label: 'Hotels'),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Investments',
            items: const [
              _ServiceItem(icon: Icons.savings, label: 'Mutual Fund SIP'),
              _ServiceItem(icon: Icons.trending_up, label: 'Stocks'),
              _ServiceItem(icon: Icons.savings, label: 'Save in Gold'),
              _ServiceItem(icon: Icons.receipt, label: 'IPO'),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Loans & Credit Cards',
            items: const [
              _ServiceItem(
                icon: Icons.account_balance_wallet,
                label: 'Paytm Postpaid',
              ),
              _ServiceItem(icon: Icons.currency_rupee, label: 'Personal Loan'),
              _ServiceItem(icon: Icons.pie_chart, label: 'Loan on Mutual Fund'),
              _ServiceItem(icon: Icons.stars, label: 'Gold Loan'),
              _ServiceItem(icon: Icons.show_chart, label: 'Free Credit Score'),
              _ServiceItem(icon: Icons.credit_card, label: 'Get Credit Card'),
              _ServiceItem(
                icon: Icons.credit_score,
                label: 'Pay Credit Card Bill',
              ),
              _ServiceItem(icon: Icons.link, label: 'Link RuPay Card to UPI'),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Deals & offers',
            items: const [
              _ServiceItem(icon: Icons.card_giftcard, label: 'Gift Vouchers'),
              _ServiceItem(icon: Icons.local_offer, label: 'Claim Deals'),
              _ServiceItem(icon: Icons.sports_esports, label: 'Game Center'),
              _ServiceItem(icon: Icons.discount, label: 'Cashback & Offers'),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'City Transit',
            items: const [
              _ServiceItem(
                icon: Icons.directions_subway,
                label: 'Metro Tickets',
              ),
              _ServiceItem(icon: Icons.gavel, label: 'Check & Pay Challan'),
              _ServiceItem(
                icon: Icons.directions_bus,
                label: 'Local Bus Tickets',
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Insurance',
            items: const [
              _ServiceItem(icon: Icons.motorcycle, label: 'Bike Insurance'),
              _ServiceItem(icon: Icons.directions_car, label: 'Car Insurance'),
              _ServiceItem(icon: Icons.favorite, label: 'Health Insurance'),
              _ServiceItem(icon: Icons.shield, label: 'All Insurance Products'),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Paytm Payments Bank',
            items: const [
              _ServiceItem(icon: Icons.account_balance, label: 'Bank A/c'),
              _ServiceItem(icon: Icons.account_balance_wallet, label: 'Wallet'),
              _ServiceItem(icon: Icons.credit_card, label: 'Manage Debit Card'),
              _ServiceItem(icon: Icons.support_agent, label: 'Bank Support'),
              _ServiceItem(icon: Icons.toll, label: 'Manage FASTag'),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

void _openCatalogAction(BuildContext context, String label) {
  switch (label) {
    case 'Mobile Recharge':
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
      return;
    case 'FASTag Recharge':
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
      return;
    case 'Electricity Bill':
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
      return;
    case 'DTH Recharge':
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
      return;
    case 'Loan EMI Payment':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const RechargeBillScreen(
            title: 'Loan EMI Payment',
            icon: Icons.credit_card,
            color: Colors.red,
            type: 'loan',
          ),
        ),
      );
      return;
    case 'Pay Credit Card Bill':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const RechargeBillScreen(
            title: 'Pay Credit Card Bill',
            icon: Icons.credit_score,
            color: Colors.pink,
            type: 'credit_card',
          ),
        ),
      );
      return;
    case 'Cashback & Offers':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ServiceDetailScreen(
            type: ServiceTypes.cashbackOffers,
          ),
        ),
      );
      return;
    case 'Save in Gold':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ServiceDetailScreen(
            type: ServiceTypes.saveGold,
          ),
        ),
      );
      return;
    case 'Free Credit Score':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ServiceDetailScreen(
            type: ServiceTypes.creditScore,
          ),
        ),
      );
      return;
    case 'Bank A/c':
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ToBankScreen()),
      );
      return;
    case 'Wallet':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const BalanceHistoryScreen(),
        ),
      );
      return;
    case 'Manage FASTag':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const RechargeBillScreen(
            title: 'Manage FASTag',
            icon: Icons.toll,
            color: Colors.indigo,
            type: 'fastag',
          ),
        ),
      );
      return;
    default:
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ServicePlaceholderScreen(label: label),
        ),
      );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search for contacts, services or deals',
        prefixIcon: const Icon(Icons.search, color: Colors.blue),
        suffixIcon: IconButton(
          icon: const Icon(Icons.mic, color: Colors.blue),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Voice search coming soon')),
            );
          },
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
      ),
    );
  }
}

class _QuickActionsRow extends StatelessWidget {
  final List<_QuickAction> actions;

  const _QuickActionsRow({required this.actions});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: actions
          .map(
            (action) => Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: OutlinedButton.icon(
                  onPressed: () => _openCatalogAction(context, action.label),
                  icon: Icon(action.icon, size: 18, color: Colors.blue),
                  label: Text(
                    action.label,
                    style: const TextStyle(fontSize: 12, color: Colors.black87),
                  ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: BorderSide(color: Colors.grey[200]!),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _QuickAction {
  final IconData icon;
  final String label;

  const _QuickAction({required this.icon, required this.label});
}

class _SectionCard extends StatelessWidget {
  final String title;
  final List<_ServiceItem> items;

  const _SectionCard({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    final rows = (items.length / 4).ceil();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.9,
            children: items
                .map((item) => _ServiceTile(item: item, rows: rows))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _ServiceItem {
  final IconData icon;
  final String label;

  const _ServiceItem({required this.icon, required this.label});
}

class _ServiceTile extends StatelessWidget {
  final _ServiceItem item;
  final int rows;

  const _ServiceTile({required this.item, required this.rows});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => _openCatalogAction(context, item.label),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(item.icon, color: Colors.blue[700], size: 28),
          const SizedBox(height: 8),
          Text(
            item.label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class ServicePlaceholderScreen extends StatelessWidget {
  final String label;

  const ServicePlaceholderScreen({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: Text(label),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.hourglass_top, size: 64, color: Colors.blue[400]),
              const SizedBox(height: 16),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'This service is being activated. We will notify you when it is ready.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('We will notify you soon'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Notify Me'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
