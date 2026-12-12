import 'package:flutter/material.dart';

class TeacherDashboard extends StatelessWidget {
  final String teacherName;

  const TeacherDashboard({
    super.key,
    required this.teacherName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4F6),

      appBar: AppBar(
        backgroundColor: const Color(0xFF780A3D),
        foregroundColor: Colors.white,
        title: const Text(
          'TIU Teacher Portal',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
       actions: [
  IconButton(
    onPressed: () {
      Navigator.pop(context);
    },
    icon: const Icon(Icons.logout),
    tooltip: 'Logout',
  ),
],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome
            Text(
              'Hello, $teacherName 👋',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF780A3D),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Welcome to your teacher dashboard.',
              style: TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 25),

            // Overview
            const Text(
              'Teaching Overview',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    'Courses',
                    '4',
                    Icons.menu_book,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    'Students',
                    '120',
                    Icons.people,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    'Assignments',
                    '8',
                    Icons.assignment,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    'Classes Today',
                    '3',
                    Icons.calendar_today,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Quick Access
            const Text(
              'Quick Access',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            _buildMenuItem(
              'My Courses',
              'Manage your teaching courses',
              Icons.menu_book,
            ),

            _buildMenuItem(
              'Student List',
              'View your enrolled students',
              Icons.people,
            ),

            _buildMenuItem(
              'Manage Grades',
              'Enter and review student grades',
              Icons.grade,
            ),

            _buildMenuItem(
              'Attendance',
              'Manage student attendance',
              Icons.fact_check,
            ),

            _buildMenuItem(
              'Announcements',
              'Share news with your students',
              Icons.campaign,
            ),

            const SizedBox(height: 25),

            // Upcoming Classes
            const Text(
              'Upcoming Classes',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.access_time,
                    color: Color(0xFF780A3D),
                    size: 30,
                  ),

                  SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mobile Application Development',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          '09:00 AM - 10:30 AM',
                          style: TextStyle(
                            color: Colors.black54,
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
      ),
    );
  }

  // Information Card
  Widget _buildInfoCard(
    String title,
    String value,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: const Color(0xFF780A3D),
            size: 28,
          ),

          const SizedBox(height: 12),

          Text(
            value,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF780A3D),
            ),
          ),

          const SizedBox(height: 5),

          Text(
            title,
            style: const TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }

  // Menu Item
  Widget _buildMenuItem(
    String title,
    String subtitle,
    IconData icon,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF7EAF0),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF780A3D),
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}