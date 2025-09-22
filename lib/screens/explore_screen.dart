import 'package:flutter/material.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  _ExploreScreenState createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final List<Map<String, dynamic>> _marineCategories = [
    {
      'title': 'Sea Turtles',
      'emoji': '🐢',
      'facts': [
        'Sea turtles have been around for over 100 million years',
        'They can live up to 100 years or more',
        'Plastic pollution is one of their biggest threats',
      ],
      'color': Color(0xFF4ECDC4),
    },
    {
      'title': 'Coral Reefs',
      'emoji': '🪸',
      'facts': [
        'Coral reefs support 25% of all marine species',
        'They are extremely sensitive to temperature changes',
        'Many reefs are bleaching due to climate change',
      ],
      'color': Color(0xFFFF6B6B),
    },
    {
      'title': 'Jellyfish',
      'emoji': '🪼',
      'facts': [
        'Jellyfish are 95% water and have no brain or heart',
        'Some species are immortal and can reverse aging',
        'They play crucial roles in marine ecosystems',
      ],
      'color': Color(0xFF9D4EDD),
    },
    {
      'title': 'Ocean Pollution',
      'emoji': '🌊',
      'facts': [
        '8 million tons of plastic enter our oceans yearly',
        'Microplastics are found in 90% of sea salt',
        'Ocean pollution affects the entire food chain',
      ],
      'color': Color(0xFF06FFA5),
    },
  ];

  final List<Map<String, dynamic>> _challenges = [
    {
      'title': 'Beach Cleanup Hero',
      'description': 'Join 5 beach cleanup events',
      'progress': 0.6,
      'reward': '100 Eco Points',
      'icon': Icons.cleaning_services,
    },
    {
      'title': 'Pollution Reporter',
      'description': 'Report 10 pollution incidents',
      'progress': 0.3,
      'reward': '75 Eco Points',
      'icon': Icons.report_problem,
    },
    {
      'title': 'Marine Educator',
      'description': 'Share 5 marine facts',
      'progress': 0.8,
      'reward': '50 Eco Points',
      'icon': Icons.school,
    },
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
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                const Text(
                  "Explore & Learn 🐠",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Discover marine life and join challenges",
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
                const SizedBox(height: 24),

                // Tab selection
                Row(
                  children: [
                    Expanded(child: _buildTabButton("Marine Facts", true)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildTabButton("Challenges", false)),
                  ],
                ),
                const SizedBox(height: 20),

                // Content
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Marine Facts Section
                        ..._marineCategories.map(
                          (category) => _buildMarineCategoryCard(category),
                        ),

                        const SizedBox(height: 24),

                        // Challenges Section
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Active Challenges 🏆",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        ..._challenges.map(
                          (challenge) => _buildChallengeCard(challenge),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabButton(String title, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFF00F5FF).withOpacity(0.2)
            : Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive ? const Color(0xFF00F5FF) : Colors.white24,
          width: 1,
        ),
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: isActive ? const Color(0xFF00F5FF) : Colors.white70,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildMarineCategoryCard(Map<String, dynamic> category) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(category['emoji'], style: const TextStyle(fontSize: 32)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  category['title'],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...category['facts'].map<Widget>(
            (fact) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsets.only(top: 6, right: 8),
                    decoration: BoxDecoration(
                      color: category['color'],
                      shape: BoxShape.circle,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      fact,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChallengeCard(Map<String, dynamic> challenge) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF00F5FF).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  challenge['icon'],
                  color: const Color(0xFF00F5FF),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      challenge['title'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      challenge['description'],
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD60A).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  challenge['reward'],
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFFFFD60A),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Progress",
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                  Text(
                    "${(challenge['progress'] * 100).toInt()}%",
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: challenge['progress'],
                backgroundColor: Colors.white24,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFF00F5FF),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
