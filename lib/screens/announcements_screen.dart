import 'package:flutter/material.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  final List<Map<String, dynamic>> announcements = const [
    {
      'title': 'Final Exam Schedule',
      'category': 'Exams',
      'date': 'December 25, 2026',
      'description':
          'The final examination schedule has been published. Students are advised to check their exam dates and times.',
      'icon': Icons.event_note,
      'color': Colors.red,
    },
    {
      'title': 'University Holiday',
      'category': 'General',
      'date': 'December 23, 2026',
      'description':
          'The university will be closed on the announced holiday. Regular classes will resume afterward.',
      'icon': Icons.calendar_today,
      'color': Colors.blue,
    },
    {
      'title': 'Registration Reminder',
      'category': 'Registration',
      'date': 'December 20, 2026',
      'description':
          'Students are reminded to complete their course registration before the deadline.',
      'icon': Icons.app_registration,
      'color': Colors.orange,
    },
    {
      'title': 'Programming Workshop',
      'category': 'Events',
      'date': 'December 18, 2026',
      'description':
          'A programming workshop will be organized for students interested in mobile application development.',
      'icon': Icons.computer,
      'color': Colors.green,
    },
    {
      'title': 'Library Working Hours',
      'category': 'General',
      'date': 'December 15, 2026',
      'description':
          'The university library has updated its working hours during the examination period.',
      'icon': Icons.local_library,
      'color': Colors.purple,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: const Text(
          'Announcements',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF780A3D),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: announcements.length,
        itemBuilder: (context, index) {
          final announcement = announcements[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 2,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor:
                            (announcement['color'] as Color)
                                .withOpacity(0.12),
                        child: Icon(
                          announcement['icon'] as IconData,
                          color: announcement['color'] as Color,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          announcement['title'] as String,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFCEAF1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          announcement['category'] as String,
                          style: const TextStyle(
                            color: Color(0xFF780A3D),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        announcement['date'] as String,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Text(
                    announcement['description'] as String,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}