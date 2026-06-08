import 'package:flutter/material.dart';
import 'package:mxpertz_task/core/const/app_colors.dart';

class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: 0,
      backgroundColor: AppColors.white,
      indicatorColor: AppColors.primary,
      destinations: [
        NavigationDestination(
          icon: Icon(Icons.home, color: AppColors.white),
          label: 'Home',
        ),
        const NavigationDestination(
          icon: Icon(Icons.grid_view),
          label: 'Category',
        ),
        const NavigationDestination(
          icon: Icon(Icons.chat_bubble_outline),
          label: 'Message',
        ),
        const NavigationDestination(
          icon: Icon(Icons.shopping_cart_outlined),
          label: 'Cart',
        ),
        const NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
        ),
      ],
    );
  }
}
