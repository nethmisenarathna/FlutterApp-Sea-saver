import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'explore_screen.dart';
import 'map_screen.dart';
import 'profile_screen.dart';
import 'leaderboard_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _floatingController;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const ExploreScreen(),
    const MapScreen(),
    const LeaderboardScreen(),
    const ProfileScreen(),
  ];

  final List<BottomNavigationBarItem> _navItems = [
    const BottomNavigationBarItem(
      icon: Icon(Icons.dashboard_rounded),
      label: 'Dashboard',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.explore_rounded),
      label: 'Explore',
    ),
    const BottomNavigationBarItem(icon: Icon(Icons.map_rounded), label: 'Map'),
    const BottomNavigationBarItem(
      icon: Icon(Icons.leaderboard_rounded),
      label: 'Leaderboard',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.person_rounded),
      label: 'Profile',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _floatingController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatingController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main content
          _screens[_currentIndex],

          // Floating sea creatures
          _buildFloatingCreatures(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF03045E), Color(0xFF0077B6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: const Color(0xFF00F5FF),
            unselectedItemColor: Colors.white70,
            selectedFontSize: 12,
            unselectedFontSize: 11,
            items: _navItems,
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingCreatures() {
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _floatingController,
          builder: (context, child) {
            return Stack(
              children: [
                // Floating jellyfish
                Positioned(
                  top: 100 + (_floatingController.value * 50),
                  right: 30,
                  child: Opacity(
                    opacity: 0.6,
                    child: Transform.scale(
                      scale: 0.3 + (_floatingController.value * 0.1),
                      child: const Text('🪼', style: TextStyle(fontSize: 40)),
                    ),
                  ),
                ),
                // Floating fish
                Positioned(
                  top: 200 + (_floatingController.value * -30),
                  left: 20,
                  child: Opacity(
                    opacity: 0.5,
                    child: Transform.scale(
                      scale: 0.4 + (_floatingController.value * 0.1),
                      child: const Text('🐠', style: TextStyle(fontSize: 35)),
                    ),
                  ),
                ),
                // Floating turtle
                Positioned(
                  bottom: 150 + (_floatingController.value * 40),
                  right: 50,
                  child: Opacity(
                    opacity: 0.4,
                    child: Transform.scale(
                      scale: 0.25 + (_floatingController.value * 0.15),
                      child: const Text('🐢', style: TextStyle(fontSize: 45)),
                    ),
                  ),
                ),
                // Floating seaweed
                Positioned(
                  bottom: 200 + (_floatingController.value * -20),
                  left: 40,
                  child: Opacity(
                    opacity: 0.3,
                    child: Transform.scale(
                      scale: 0.35 + (_floatingController.value * 0.1),
                      child: const Text('🌿', style: TextStyle(fontSize: 30)),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
