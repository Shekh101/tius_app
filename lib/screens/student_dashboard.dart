import 'package:flutter/material.dart';
import 'courses_screen.dart';
import 'schedule_screen.dart';
import 'grades_screen.dart';
import 'attendance_screen.dart';
import 'announcements_screen.dart';
import 'student_profile_screen.dart';

class StudentDashboard extends StatelessWidget {
  final String studentName;

  const StudentDashboard({
    super.key,
    required this.studentName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4F6),

      appBar: AppBar(
        backgroundColor: const Color(0xFF780A3D),
        foregroundColor: Colors.white,
        title: const Text(
          'TIU Student Portal',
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

            // Welcome Section
            Text(
              'Hello, $studentName 👋',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF780A3D),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Welcome to your student dashboard.',
              style: TextStyle(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 25),

            // Academic Overview
            const Text(
              'Academic Overview',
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
                    '6',
                    Icons.menu_book,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    'GPA',
                    '3.65',
                    Icons.grade,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    'Attendance',
                    '92%',
                    Icons.calendar_month,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    'Assignments',
                    '3',
                    Icons.assignment,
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
       'View your enrolled courses',
        Icons.menu_book,
       onTap: () {
        Navigator.push(
         context,
        MaterialPageRoute(
         builder: (context) => const CoursesScreen(),
      ),
    );
  },
),


_buildMenuItem(
  'My Profile',
  'View your personal and academic information',
  Icons.person,
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const StudentProfileScreen(),
      ),
    );
  },
),


_buildMenuItem(
  'Attendance',
  'Check your attendance records',
  Icons.fact_check,
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AttendanceScreen(),
      ),
    );
  },
),


            _buildMenuItem(
  'My Schedule',
  'View your weekly timetable',
  Icons.calendar_month,
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ScheduleScreen(),
      ),
    );
  },
),

      _buildMenuItem(
       'My Grades',
       'View your academic results',
        Icons.grade,
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const GradesScreen(),
      ),
    );
  },
),

           _buildMenuItem(
  'Announcements',
  'Stay updated with university news',
  Icons.campaign,
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AnnouncementsScreen(),
      ),
    );
  },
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

  // Academic Information Card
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
            style: const TextStyle(
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  // Quick Access Menu Item
 Widget _buildMenuItem(
  String title,
  String subtitle,
  IconData icon, {
  VoidCallback? onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(15),
    child: Container(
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
    ),
  );
}
}
