import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final Map<String, dynamic> _userProfile = {
    'name': 'Ocean Hero',
    'email': 'oceanhero@example.com',
    'level': 'Ocean Rookie',
    'totalPoints': 1250,
    'joinDate': 'March 2024',
    'avatar': '👤',
    'stats': {'cleanups': 12, 'reports': 8, 'badges': 5, 'hours': 24},
  };

  final List<Map<String, dynamic>> _recentBadges = [
    {
      'name': 'Ocean Guardian',
      'icon': Icons.shield,
      'color': Color(0xFF4ECDC4),
      'description': 'Reached 1000 eco points',
      'earnedDate': '2 days ago',
    },
    {
      'name': 'Pollution Reporter',
      'icon': Icons.report,
      'color': Color(0xFFFF6B6B),
      'description': 'Reported 10 pollution incidents',
      'earnedDate': '1 week ago',
    },
    {
      'name': 'First Cleanup',
      'icon': Icons.cleaning_services,
      'color': Color(0xFFFFD60A),
      'description': 'Participated in first beach cleanup',
      'earnedDate': '2 weeks ago',
    },
  ];

  final List<Map<String, dynamic>> _menuItems = [
    {'title': 'Edit Profile', 'icon': Icons.edit, 'color': Color(0xFF00F5FF)},
    {
      'title': 'Notification Settings',
      'icon': Icons.notifications,
      'color': Color(0xFF4ECDC4),
    },
    {
      'title': 'Privacy Settings',
      'icon': Icons.privacy_tip,
      'color': Color(0xFF9D4EDD),
    },
    {'title': 'Help & Support', 'icon': Icons.help, 'color': Color(0xFFFFD60A)},
    {'title': 'About', 'icon': Icons.info, 'color': Color(0xFF06FFA5)},
    {'title': 'Sign Out', 'icon': Icons.logout, 'color': Color(0xFFFF6B6B)},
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Header
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Profile 👤",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Profile Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00F5FF), Color(0xFF0077B6)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00F5FF).withOpacity(0.3),
                        blurRadius: 15,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Avatar and Basic Info
                      Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                            ),
                            child: Center(
                              child: Text(
                                _userProfile['avatar'],
                                style: const TextStyle(fontSize: 40),
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _userProfile['name'],
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  _userProfile['level'],
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white70,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.eco,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        "${_userProfile['totalPoints']} pts",
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Stats Row
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatItem(
                              "Cleanups",
                              "${_userProfile['stats']['cleanups']}",
                              Icons.cleaning_services,
                            ),
                          ),
                          Expanded(
                            child: _buildStatItem(
                              "Reports",
                              "${_userProfile['stats']['reports']}",
                              Icons.report,
                            ),
                          ),
                          Expanded(
                            child: _buildStatItem(
                              "Badges",
                              "${_userProfile['stats']['badges']}",
                              Icons.badge,
                            ),
                          ),
                          Expanded(
                            child: _buildStatItem(
                              "Hours",
                              "${_userProfile['stats']['hours']}",
                              Icons.access_time,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Recent Badges
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Recent Badges 🏆",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ..._recentBadges.map((badge) => _buildBadgeItem(badge)),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Menu Items
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Column(
                    children: _menuItems
                        .map((item) => _buildMenuItem(item))
                        .toList(),
                  ),
                ),

                const SizedBox(height: 24),

                // Member Since
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        color: Colors.white54,
                        size: 16,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Member since ${_userProfile['joinDate']}",
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 10, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildBadgeItem(Map<String, dynamic> badge) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: badge['color'].withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(badge['icon'], color: badge['color'], size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  badge['name'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  badge['description'],
                  style: const TextStyle(fontSize: 11, color: Colors.white70),
                ),
              ],
            ),
          ),
          Text(
            badge['earnedDate'],
            style: const TextStyle(fontSize: 10, color: Colors.white54),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(Map<String, dynamic> item) {
    return InkWell(
      onTap: () => _handleMenuTap(item['title']),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.white.withOpacity(0.1), width: 1),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: item['color'].withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(item['icon'], color: item['color'], size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                item['title'],
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.white54),
          ],
        ),
      ),
    );
  }

  void _handleMenuTap(String title) {
    String message;
    switch (title) {
      case 'Sign Out':
        message = "Sign out functionality would be implemented here.";
        break;
      case 'Edit Profile':
        message = "Profile editing screen would open here.";
        break;
      case 'Notification Settings':
        message = "Notification preferences would be configured here.";
        break;
      case 'Privacy Settings':
        message = "Privacy and security settings would be managed here.";
        break;
      case 'Help & Support':
        message = "Help center and support options would be available here.";
        break;
      case 'About':
        message = "App information and version details would be shown here.";
        break;
      default:
        message = "$title feature coming soon!";
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF03045E),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        content: Text(message, style: const TextStyle(color: Colors.white70)),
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
