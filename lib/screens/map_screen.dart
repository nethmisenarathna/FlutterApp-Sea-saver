import 'package:flutter/material.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final List<Map<String, dynamic>> _pollutionReports = [
    {
      'id': 1,
      'type': 'Plastic Waste',
      'location': 'Santa Monica Beach',
      'severity': 'High',
      'status': 'Active',
      'reporter': 'Ocean Hero',
      'time': '2 hours ago',
      'icon': Icons.delete,
      'color': Color(0xFFFF6B6B),
    },
    {
      'id': 2,
      'type': 'Oil Spill',
      'location': 'Venice Beach',
      'severity': 'Critical',
      'status': 'Investigating',
      'reporter': 'Beach Walker',
      'time': '5 hours ago',
      'icon': Icons.water_drop,
      'color': Color(0xFF000000),
    },
    {
      'id': 3,
      'type': 'Chemical Runoff',
      'location': 'Malibu Coast',
      'severity': 'Medium',
      'status': 'Resolved',
      'reporter': 'Eco Warrior',
      'time': '1 day ago',
      'icon': Icons.science,
      'color': Color(0xFFFFD60A),
    },
  ];

  final List<Map<String, dynamic>> _cleanupEvents = [
    {
      'title': 'Santa Monica Beach Cleanup',
      'date': 'Tomorrow, 9:00 AM',
      'participants': 42,
      'organizer': 'Ocean Guardians',
      'description': 'Join us for a morning beach cleanup!',
    },
    {
      'title': 'Venice Pier Restoration',
      'date': 'This Saturday, 8:00 AM',
      'participants': 28,
      'organizer': 'Venice Eco Group',
      'description': 'Help restore the pier ecosystem.',
    },
    {
      'title': 'Malibu Coral Monitoring',
      'date': 'Next Sunday, 10:00 AM',
      'participants': 15,
      'organizer': 'Marine Biology Club',
      'description': 'Monitor and document coral health.',
    },
  ];

  int _selectedTab = 0;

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
                      "Ocean Map 🗺️",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Track pollution and cleanup events",
                      style: TextStyle(fontSize: 16, color: Colors.white70),
                    ),
                    const SizedBox(height: 20),

                    // Mock Map Area
                    Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: Stack(
                        children: [
                          // Map background
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              width: double.infinity,
                              height: double.infinity,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    const Color(0xFF00B4D8).withOpacity(0.3),
                                    const Color(0xFF0077B6).withOpacity(0.5),
                                  ],
                                ),
                              ),
                              child: const Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.map,
                                      size: 48,
                                      color: Colors.white54,
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      "Interactive Map",
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      "Coming Soon",
                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Map markers
                          Positioned(
                            top: 40,
                            left: 60,
                            child: _buildMapMarker(
                              Icons.delete,
                              const Color(0xFFFF6B6B),
                              "Plastic",
                            ),
                          ),
                          Positioned(
                            top: 80,
                            right: 80,
                            child: _buildMapMarker(
                              Icons.cleaning_services,
                              const Color(0xFF4ECDC4),
                              "Cleanup",
                            ),
                          ),
                          Positioned(
                            bottom: 60,
                            left: 100,
                            child: _buildMapMarker(
                              Icons.water_drop,
                              const Color(0xFF000000),
                              "Oil Spill",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Tab Selection
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Expanded(child: _buildTabButton("Reports", 0)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildTabButton("Events", 1)),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: _selectedTab == 0
                      ? _buildReportsContent()
                      : _buildEventsContent(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMapMarker(IconData icon, Color color, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 8,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: 16),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabButton(String title, int index) {
    bool isActive = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: Container(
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
      ),
    );
  }

  Widget _buildReportsContent() {
    return ListView.builder(
      itemCount: _pollutionReports.length,
      itemBuilder: (context, index) {
        final report = _pollutionReports[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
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
                      color: report['color'].withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      report['icon'],
                      color: report['color'],
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          report['type'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          report['location'],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getSeverityColor(
                        report['severity'],
                      ).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      report['severity'],
                      style: TextStyle(
                        fontSize: 10,
                        color: _getSeverityColor(report['severity']),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "By ${report['reporter']} • ${report['time']}",
                    style: const TextStyle(fontSize: 11, color: Colors.white60),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(report['status']).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      report['status'],
                      style: TextStyle(
                        fontSize: 10,
                        color: _getStatusColor(report['status']),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEventsContent() {
    return ListView.builder(
      itemCount: _cleanupEvents.length,
      itemBuilder: (context, index) {
        final event = _cleanupEvents[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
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
                      color: const Color(0xFF4ECDC4).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.event,
                      color: Color(0xFF4ECDC4),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event['title'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          event['date'],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      const Icon(Icons.group, color: Colors.white54, size: 16),
                      Text(
                        "${event['participants']}",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                event['description'],
                style: const TextStyle(fontSize: 12, color: Colors.white70),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "By ${event['organizer']}",
                    style: const TextStyle(fontSize: 11, color: Colors.white60),
                  ),
                  ElevatedButton(
                    onPressed: () => _joinEvent(event['title']),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00F5FF),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      minimumSize: Size.zero,
                    ),
                    child: const Text(
                      "Join",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Color _getSeverityColor(String severity) {
    switch (severity) {
      case 'Critical':
        return const Color(0xFFFF0000);
      case 'High':
        return const Color(0xFFFF6B6B);
      case 'Medium':
        return const Color(0xFFFFD60A);
      case 'Low':
        return const Color(0xFF4ECDC4);
      default:
        return Colors.white;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active':
        return const Color(0xFFFF6B6B);
      case 'Investigating':
        return const Color(0xFFFFD60A);
      case 'Resolved':
        return const Color(0xFF4ECDC4);
      default:
        return Colors.white;
    }
  }

  void _joinEvent(String eventTitle) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF03045E),
        title: const Text("Join Event", style: TextStyle(color: Colors.white)),
        content: Text(
          "You're about to join: $eventTitle\n\nWe'll send you location details and updates!",
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.white54),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Joined $eventTitle! 🌊"),
                  backgroundColor: const Color(0xFF00F5FF),
                ),
              );
            },
            child: const Text(
              "Join",
              style: TextStyle(color: Color(0xFF00F5FF)),
            ),
          ),
        ],
      ),
    );
  }
}
