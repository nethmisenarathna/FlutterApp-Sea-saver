import 'package:flutter/material.dart';

class WatchHomeScreen extends StatefulWidget {
  const WatchHomeScreen({Key? key}) : super(key: key);

  @override
  _WatchHomeScreenState createState() => _WatchHomeScreenState();
}

class _WatchHomeScreenState extends State<WatchHomeScreen> {
  int _currentIndex = 0;

  final List<String> _screens = [
    'Dashboard',
    'Stats',
    'Quick Actions',
    'Profile'
  ];

  final List<IconData> _icons = [
    Icons.dashboard_rounded,
    Icons.bar_chart_rounded,
    Icons.add_task_rounded,
    Icons.person_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF03045E), Color(0xFF0077B6), Color(0xFF00B4D8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: _buildWatchContent(),
        ),
      ),
    );
  }

  Widget _buildWatchContent() {
    switch (_currentIndex) {
      case 0:
        return _buildWatchDashboard();
      case 1:
        return _buildWatchStats();
      case 2:
        return _buildWatchQuickActions();
      case 3:
        return _buildWatchProfile();
      default:
        return _buildWatchDashboard();
    }
  }

  Widget _buildWatchDashboard() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Watch Header
          const Text(
            "🌊 Sea Saver",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),

          // Eco Points Circle
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF00F5FF), width: 3),
              color: Colors.white.withOpacity(0.1),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "1,250",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00F5FF),
                  ),
                ),
                Text(
                  "ECO POINTS",
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),

          // Quick Stats
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildWatchStatItem("12", "Cleanups", Icons.cleaning_services),
              _buildWatchStatItem("8", "Reports", Icons.report),
              _buildWatchStatItem("5", "Badges", Icons.badge),
            ],
          ),

          const Spacer(),

          // Navigation Dots
          _buildWatchNavigation(),
        ],
      ),
    );
  }

  Widget _buildWatchStats() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text(
            "📊 Your Stats",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),

          Expanded(
            child: ListView(
              children: [
                _buildWatchStatCard("Cleanups This Week", "3", Icons.cleaning_services, const Color(0xFF4ECDC4)),
                _buildWatchStatCard("Total Hours", "24", Icons.access_time, const Color(0xFFFFD60A)),
                _buildWatchStatCard("Points Earned", "350", Icons.eco, const Color(0xFF00F5FF)),
                _buildWatchStatCard("Rank", "#6", Icons.leaderboard, const Color(0xFF9D4EDD)),
              ],
            ),
          ),

          _buildWatchNavigation(),
        ],
      ),
    );
  }

  Widget _buildWatchQuickActions() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text(
            "⚡ Quick Actions",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildWatchActionButton(
                  "Log Cleanup",
                  Icons.add_task,
                  const Color(0xFF4ECDC4),
                  () => _showWatchDialog("Cleanup logged! 🌊"),
                ),
                _buildWatchActionButton(
                  "Report Issue",
                  Icons.report_problem,
                  const Color(0xFFFF6B6B),
                  () => _showWatchDialog("Report submitted! 📱"),
                ),
                _buildWatchActionButton(
                  "Check In",
                  Icons.location_on,
                  const Color(0xFF00F5FF),
                  () => _showWatchDialog("Checked in! 📍"),
                ),
              ],
            ),
          ),

          _buildWatchNavigation(),
        ],
      ),
    );
  }

  Widget _buildWatchProfile() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text(
            "👤 Profile",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),

          // Profile Avatar
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF00F5FF).withOpacity(0.2),
              border: Border.all(color: const Color(0xFF00F5FF), width: 2),
            ),
            child: const Icon(
              Icons.person,
              size: 30,
              color: Color(0xFF00F5FF),
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            "Ocean Hero",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const Text(
            "Ocean Rookie • Level 2",
            style: TextStyle(
              fontSize: 12,
              color: Colors.white70,
            ),
          ),

          const SizedBox(height: 20),

          // Recent Badges
          const Text(
            "Recent Badges 🏆",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildWatchBadge(Icons.shield, const Color(0xFF4ECDC4)),
              _buildWatchBadge(Icons.report, const Color(0xFFFF6B6B)),
              _buildWatchBadge(Icons.cleaning_services, const Color(0xFFFFD60A)),
            ],
          ),

          const Spacer(),

          _buildWatchNavigation(),
        ],
      ),
    );
  }

  Widget _buildWatchStatItem(String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF00F5FF), size: 16),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 8,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  Widget _buildWatchStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: color, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWatchActionButton(String title, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWatchBadge(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _buildWatchNavigation() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        _screens.length,
        (index) => GestureDetector(
          onTap: () => setState(() => _currentIndex = index),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _currentIndex == index
                  ? const Color(0xFF00F5FF)
                  : Colors.white.withOpacity(0.3),
            ),
            child: Icon(
              _icons[index],
              size: 16,
              color: _currentIndex == index ? Colors.black : Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  void _showWatchDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF03045E),
        content: Text(
          message,
          style: const TextStyle(color: Colors.white),
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK", style: TextStyle(color: Color(0xFF00F5FF))),
          ),
        ],
      ),
    );
  }
}