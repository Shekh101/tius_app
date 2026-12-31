import 'package:flutter/material.dart';
import '../data/sample_courses.dart';
import '../data/sample_grades.dart';
import '../data/sample_user.dart';

class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

  final Color maroon = const Color(0xFF780A3D);
  final Color gold = const Color(0xFFE6A323);

  @override
  Widget build(BuildContext context) {
    final student = sampleUsers.firstWhere(
      (user) => user.role == 'student',
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4F6),

      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: maroon,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: maroon,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 55,
                      color: maroon,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    student.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    'Student ID: ${student.id}',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: gold,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Student',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            _buildSectionTitle('Personal Information'),

            _buildInfoCard([
              _buildInfoRow(
                Icons.person_outline,
                'Full Name',
                student.name,
              ),
              _buildInfoRow(
                Icons.badge_outlined,
                'Student ID',
                student.id,
              ),
              _buildInfoRow(
                Icons.school_outlined,
                'Role',
                student.role.toUpperCase(),
              ),
            ]),

            const SizedBox(height: 20),

            _buildSectionTitle('Academic Information'),

            _buildInfoCard([
              _buildInfoRow(
                Icons.account_balance_outlined,
                'University',
                'Tishk International University',
              ),
              _buildInfoRow(
                Icons.business_outlined,
                'College',
                'College of Engineering and Computer Science',
              ),
              _buildInfoRow(
                Icons.computer_outlined,
                'Department',
                'Computer Science',
              ),
              _buildInfoRow(
                Icons.calendar_month_outlined,
                'Academic Level',
                'Third Year',
              ),
              _buildInfoRow(
                Icons.menu_book_outlined,
                'Enrolled Courses',
                '${sampleCourses.length} courses',
              ),
              _buildInfoRow(
                Icons.star_outline,
                'GPA',
                calculateGpa(student.id).toStringAsFixed(2),
              ),
            ]),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: maroon,
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: maroon,
            size: 22,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}