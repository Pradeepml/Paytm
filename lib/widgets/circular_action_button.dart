import 'package:flutter/material.dart';

/// Circular action button widget used in UPI Transfer section
class CircularActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  const CircularActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      borderRadius: BorderRadius.circular(40),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color.fromARGB(255, 255, 255, 255), size: 24), // white
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 78,
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                height: 1.1,
              ),
              maxLines: 2,
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }
}
