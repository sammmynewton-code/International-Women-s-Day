import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;

  const BottomNavBar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFFE31651), // primary
      unselectedItemColor: Colors.grey.shade400,
      showUnselectedLabels: true,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 1),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 1),
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'HOME',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.favorite_outline),
          activeIcon: Icon(Icons.favorite),
          label: 'SAVED',
        ),
        BottomNavigationBarItem(
          icon: Transform.translate(
            offset: const Offset(0, -10),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Color(0xFFE31651),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x4DE31651),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  )
                ]
              ),
              child: const Icon(Icons.shopping_cart, color: Colors.white, size: 28),
            ),
          ),
          label: '',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.redeem_outlined),
          activeIcon: Icon(Icons.redeem),
          label: 'DEALS',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'PROFILE',
        ),
      ],
      onTap: (index) {
        // Navigation logic based on index
        if (index == 0) Navigator.pushReplacementNamed(context, '/home');
        if (index == 2) Navigator.pushReplacementNamed(context, '/cart');
        if (index == 4) Navigator.pushReplacementNamed(context, '/profile');
        if (index == 1) Navigator.pushReplacementNamed(context, '/wishlist');
      },
    );
  }
}
