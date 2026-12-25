import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/glass_bottom_nav_bar.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/top_app_bar_shell.dart';

class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({
    super.key,
    required this.navigationShell,
  });

  static const String? _profileUrl = null;

  @override
  Widget build(BuildContext context) {
    final String location = GoRouterState.of(context).matchedLocation;
    final bool isSearch = location.contains('search');

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: isSearch 
          ? null 
          : TopAppBarShell(
              profileImageUrl: _profileUrl,
              onProfilePressed: () => navigationShell.goBranch(3),
              onMenuPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Menu coming soon!')),
                );
              },
            ),
      body: navigationShell,
      bottomNavigationBar: GlassBottomNavBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        items: [
          GlassBottomNavBarItem(icon: Icons.explore, label: 'Explore'),
          GlassBottomNavBarItem(icon: Icons.directions_car, label: 'My Rides'),
          GlassBottomNavBarItem(icon: Icons.chat_bubble, label: 'Inbox'),
          GlassBottomNavBarItem(icon: Icons.account_circle, label: 'Profile'),
        ],
      ),
    );
  }
}
