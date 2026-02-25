import 'package:flutter/material.dart';

class CatAvatar extends StatelessWidget {
  final double size;

  const CatAvatar({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    const String catImageUrl =
        'https://www.bing.com/th/id/OIP.Fl4mmh83RVNjecba1pFSLAHaJ3?w=160&h=211&c=8&rs=1&qlt=90&o=6&dpr=1.1&pid=3.1&rm=2';

    return SizedBox(
      width: size,
      height: size,
      child: ClipOval(
        child: Image.network(
          catImageUrl,
          fit: BoxFit.cover,
          width: size,
          height: size,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.blue[100],
              child: const Icon(Icons.pets, color: Colors.blue),
            );
          },
        ),
      ),
    );
  }
}
