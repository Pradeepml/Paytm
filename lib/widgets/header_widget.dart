import 'package:flutter/material.dart';
import '../screens/services_catalog_screen.dart';
import '../screens/profile_screen.dart';
import '../widgets/cat_avatar.dart';

/// Header widget with profile, app logo, search and notification icons
class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 250, 250, 250), //white
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Profile Avatar
          InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfileScreen(),
                ),
              );
            },
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.blue[100],
              child: const CatAvatar(size: 34),
            ),
          ),

          const SizedBox(width: 12),

          // App Logo Text
          Row(
            children: [
              const Text(
                'paytm',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F4BA6),
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.favorite, color: Color(0xFFE53935), size: 16),
              const SizedBox(width: 4),
              const Text(
                'UPI',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F4BA6),
                ),
              ),
            ],
          ),

          const Spacer(),

          // Search Icon
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ServicesCatalogScreen(),
                ),
              );
            },
          ),

          // Notification Bell
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PlaceholderScreen(
                    title: 'Notifications',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
