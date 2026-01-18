import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/search/presentation/search_screen.dart';
import '../../features/create/presentation/create_screen.dart';
import '../../features/inbox/presentation/inbox_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithBottomNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/search',
                builder: (context, state) => const SearchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/create',
                builder: (context, state) => const CreateScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/updates',
                builder: (context, state) => const InboxScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

class ScaffoldWithBottomNavBar extends StatelessWidget {
  const ScaffoldWithBottomNavBar({required this.navigationShell, super.key});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (int idx) => navigationShell.goBranch(
            idx,
            initialLocation: idx == navigationShell.currentIndex, // Pop to root if tapped again
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          indicatorColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          height: 60,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysHide, // Pinterest hides labels usually? Actually they keep them sometimes, but minimalistic is icon only. The mockup has specific icons. I'll keep labels hidden or small.
          destinations: const <Widget>[
             NavigationDestination(
              icon: Icon(Icons.home_outlined, size: 30),
              selectedIcon: Icon(Icons.home_filled, size: 30),
              label: 'Home',
            ),
             NavigationDestination(
              icon: Icon(Icons.search, size: 30),
              selectedIcon: Icon(Icons.search_rounded, size: 30),
              label: 'Search',
            ),
             NavigationDestination(
              icon: Icon(Icons.add, size: 30),
              selectedIcon: Icon(Icons.add_circle, size: 30),
              label: 'Create',
            ),
             NavigationDestination(
              icon: Icon(Icons.notifications_outlined, size: 30),
              selectedIcon: Icon(Icons.notifications, size: 30),
              label: 'Updates',
            ),
             NavigationDestination(
              icon: Icon(Icons.person_outline, size: 30),
              selectedIcon: Icon(Icons.person, size: 30),
              label: 'Saved',
            ),
          ],
        ),
      ),
    );
  }
}
