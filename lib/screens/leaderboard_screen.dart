import 'package:flutter/material.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({Key? key}) : super(key: key);

  @override
  _LeaderboardScreenState createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _globalLeaders = [
    {
      'rank': 1,
      'name': 'Ocean Guardian',
      'points': 15420,
      'avatar': '🏆',
      'level': 'Sea Master',
      'cleanups': 45,
      'reports': 23,
    },
    {
      'rank': 2,
      'name': 'Coral Protector',
      'points': 12850,
      'avatar': '🪸',
      'level': 'Reef Expert',
      'cleanups': 38,
      'reports': 19,
    },
    {
      'rank': 3,
      'name': 'Wave Rider',
      'points': 11200,
      'avatar': '🌊',
      'level': 'Ocean Warrior',
      'cleanups': 35,
      'reports': 16,
    },
    {
      'rank': 4,
      'name': 'Turtle Friend',
      'points': 9800,
      'avatar': '🐢',
      'level': 'Marine Helper',
      'cleanups': 28,
      'reports': 14,
    },
    {
      'rank': 5,
      'name': 'Blue Defender',
      'points': 8650,
      'avatar': '🐠',
      'level': 'Sea Saver',
      'cleanups': 24,
      'reports': 12,
    },
    {
      'rank': 6,
      'name': 'You',
      'points': 1250,
      'avatar': '👤',
      'level': 'Ocean Rookie',
      'cleanups': 12,
      'reports': 8,
    },
  ];

  final List<Map<String, dynamic>> _localLeaders = [
    {
      'rank': 1,
      'name': 'Beach Walker',
      'points': 3420,
      'avatar': '🏖️',
      'location': 'Santa Monica',
      'cleanups': 15,
    },
    {
      'rank': 2,
      'name': 'Coast Guard',
      'points': 2850,
      'avatar': '⚓',
      'location': 'Venice Beach',
      'cleanups': 12,
    },
    {
      'rank': 3,
      'name': 'You',
      'points': 1250,
      'avatar': '👤',
      'location': 'Los Angeles',
      'cleanups': 12,
    },
    {
      'rank': 4,
      'name': 'Sea Scout',
      'points': 980,
      'avatar': '🔍',
      'location': 'Malibu',
      'cleanups': 8,
    },
    {
      'rank': 5,
      'name': 'Eco Warrior',
      'points': 750,
      'avatar': '♻️',
      'location': 'Manhattan Beach',
      'cleanups': 6,
    },
  ];

  final List<Map<String, dynamic>> _achievements = [
    {
      'title': 'First Cleanup',
      'description': 'Participated in your first beach cleanup',
      'icon': Icons.cleaning_services,
      'earned': true,
      'rarity': 'Common',
    },
    {
      'title': 'Pollution Reporter',
      'description': 'Reported 10 pollution incidents',
      'icon': Icons.report,
      'earned': true,
      'rarity': 'Uncommon',
    },
    {
      'title': 'Ocean Guardian',
      'description': 'Reached 1000 eco points',
      'icon': Icons.shield,
      'earned': true,
      'rarity': 'Rare',
    },
    {
      'title': 'Marine Educator',
      'description': 'Shared 50 marine facts',
      'icon': Icons.school,
      'earned': false,
      'rarity': 'Epic',
    },
    {
      'title': 'Sea Master',
      'description': 'Complete 100 cleanup activities',
      'icon': Icons.star,
      'earned': false,
      'rarity': 'Legendary',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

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
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Leaderboard 🏆",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "See how you rank among ocean heroes",
                      style: TextStyle(fontSize: 16, color: Colors.white70),
                    ),
                    const SizedBox(height: 20),

                    // Your Rank Card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF00F5FF), Color(0xFF0077B6)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF00F5FF).withOpacity(0.3),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          const Text('👤', style: TextStyle(fontSize: 32)),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Your Rank: #6 Global",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const Text(
                                  "Ocean Rookie • 1,250 points",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              "Level 2",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Tabs
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: const Color(0xFF00F5FF),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.white70,
                  labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                  tabs: const [
                    Tab(text: "Global"),
                    Tab(text: "Local"),
                    Tab(text: "Badges"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Tab Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildGlobalLeaderboard(),
                    _buildLocalLeaderboard(),
                    _buildAchievements(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlobalLeaderboard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: ListView.builder(
        itemCount: _globalLeaders.length,
        itemBuilder: (context, index) {
          final leader = _globalLeaders[index];
          bool isUser = leader['name'] == 'You';

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isUser
                  ? const Color(0xFF00F5FF).withOpacity(0.2)
                  : Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isUser ? const Color(0xFF00F5FF) : Colors.white24,
              ),
            ),
            child: Row(
              children: [
                // Rank
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _getRankColor(leader['rank']),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      "#${leader['rank']}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Avatar
                Text(leader['avatar'], style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 12),

                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        leader['name'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isUser
                              ? const Color(0xFF00F5FF)
                              : Colors.white,
                        ),
                      ),
                      Text(
                        "${leader['level']} • ${leader['cleanups']} cleanups",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),

                // Points
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "${leader['points']}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isUser ? const Color(0xFF00F5FF) : Colors.white,
                      ),
                    ),
                    const Text(
                      "points",
                      style: TextStyle(fontSize: 10, color: Colors.white70),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLocalLeaderboard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: ListView.builder(
        itemCount: _localLeaders.length,
        itemBuilder: (context, index) {
          final leader = _localLeaders[index];
          bool isUser = leader['name'] == 'You';

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isUser
                  ? const Color(0xFF00F5FF).withOpacity(0.2)
                  : Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isUser ? const Color(0xFF00F5FF) : Colors.white24,
              ),
            ),
            child: Row(
              children: [
                // Rank
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _getRankColor(leader['rank']),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      "#${leader['rank']}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Avatar
                Text(leader['avatar'], style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 12),

                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        leader['name'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isUser
                              ? const Color(0xFF00F5FF)
                              : Colors.white,
                        ),
                      ),
                      Text(
                        "${leader['location']} • ${leader['cleanups']} cleanups",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),

                // Points
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "${leader['points']}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isUser ? const Color(0xFF00F5FF) : Colors.white,
                      ),
                    ),
                    const Text(
                      "points",
                      style: TextStyle(fontSize: 10, color: Colors.white70),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAchievements() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: ListView.builder(
        itemCount: _achievements.length,
        itemBuilder: (context, index) {
          final achievement = _achievements[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: achievement['earned']
                  ? Colors.white.withOpacity(0.15)
                  : Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: achievement['earned'] ? Colors.white24 : Colors.white12,
              ),
            ),
            child: Row(
              children: [
                // Achievement Icon
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: achievement['earned']
                        ? _getRarityColor(achievement['rarity'])
                        : Colors.white24,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    achievement['icon'],
                    color: achievement['earned']
                        ? Colors.white
                        : Colors.white38,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),

                // Achievement Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              achievement['title'],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: achievement['earned']
                                    ? Colors.white
                                    : Colors.white60,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _getRarityColor(
                                achievement['rarity'],
                              ).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              achievement['rarity'],
                              style: TextStyle(
                                fontSize: 10,
                                color: _getRarityColor(achievement['rarity']),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        achievement['description'],
                        style: TextStyle(
                          fontSize: 12,
                          color: achievement['earned']
                              ? Colors.white70
                              : Colors.white54,
                        ),
                      ),
                    ],
                  ),
                ),

                // Status
                if (achievement['earned'])
                  const Icon(
                    Icons.check_circle,
                    color: Color(0xFF4ECDC4),
                    size: 24,
                  )
                else
                  const Icon(Icons.lock, color: Colors.white38, size: 24),
              ],
            ),
          );
        },
      ),
    );
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return const Color(0xFFFFD700); // Gold
      case 2:
        return const Color(0xFFC0C0C0); // Silver
      case 3:
        return const Color(0xFFCD7F32); // Bronze
      default:
        return const Color(0xFF0077B6);
    }
  }

  Color _getRarityColor(String rarity) {
    switch (rarity) {
      case 'Common':
        return const Color(0xFF9E9E9E);
      case 'Uncommon':
        return const Color(0xFF4ECDC4);
      case 'Rare':
        return const Color(0xFF3F51B5);
      case 'Epic':
        return const Color(0xFF9C27B0);
      case 'Legendary':
        return const Color(0xFFFF9800);
      default:
        return Colors.white;
    }
  }
}
