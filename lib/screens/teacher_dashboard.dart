import 'package:flutter/material.dart';
import '../data/sample_assignments.dart';
import '../data/sample_courses.dart';
import '../data/sample_students.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/dashboard_card.dart';
import '../widgets/navigation_menu.dart';
import '../widgets/quick_access_bottom_bar.dart';
import 'teacher_announcements_screen.dart';
import 'teacher_attendance_screen.dart';
import 'teacher_courses_screen.dart';
import 'teacher_manage_grades_screen.dart';
import 'teacher_student_list_screen.dart';

class TeacherDashboard extends StatefulWidget {
  final String teacherName;

  const TeacherDashboard({
    super.key,
    required this.teacherName,
  });

  @override
  State<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends State<TeacherDashboard> {
  Future<void> openScreen(Widget screen) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final courses = coursesForTeacher(widget.teacherName);
    final List<String> courseCodes = [];

    for (final course in courses) {
      courseCodes.add(course.courseCode);
    }

    return Scaffold(
      appBar: CustomAppBar(
        title: 'TIU Teacher Portal',
        actions: [
          IconButton(
            onPressed: () {
              showLogoutDialog(context);
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      bottomNavigationBar: QuickAccessBottomBar(
        destinations: [
          QuickAccessDestination(
            label: 'Courses',
            icon: Icons.menu_book,
            onTap: () => openScreen(
              TeacherCoursesScreen(teacherName: widget.teacherName),
            ),
          ),
          QuickAccessDestination(
            label: 'Students',
            icon: Icons.people,
            onTap: () => openScreen(
              TeacherStudentListScreen(teacherName: widget.teacherName),
            ),
          ),
          QuickAccessDestination(
            label: 'Grades',
            icon: Icons.grade,
            onTap: () => openScreen(
              TeacherManageGradesScreen(teacherName: widget.teacherName),
            ),
          ),
          QuickAccessDestination(
            label: 'Attendance',
            icon: Icons.fact_check,
            onTap: () => openScreen(
              TeacherAttendanceScreen(teacherName: widget.teacherName),
            ),
          ),
          QuickAccessDestination(
            label: 'News',
            icon: Icons.campaign,
            onTap: () => openScreen(
              TeacherAnnouncementsScreen(teacherName: widget.teacherName),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${widget.teacherName}',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppTheme.maroon,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Welcome to your teacher dashboard.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 25),
            _buildSectionTitle('Teaching Overview'),
            DashboardOverview(
              cards: [
                DashboardCard(
                  title: 'Courses',
                  value: '${courses.length}',
                  icon: Icons.menu_book,
                ),
                DashboardCard(
                  title: 'Students',
                  value: '${countStudentsInCourses(courses)}',
                  icon: Icons.people,
                ),
                DashboardCard(
                  title: 'Assignments',
                  value: '${assignmentsForCourses(courseCodes)}',
                  icon: Icons.assignment,
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('Announcements'),
            NavigationMenuItem(
              title: 'View Announcements',
              subtitle: 'Share news with your students',
              icon: Icons.campaign,
              onTap: () => openScreen(
                TeacherAnnouncementsScreen(teacherName: widget.teacherName),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(
              color: AppTheme.gold,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 9),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF29232A),
            ),
          ),
        ],
      ),
    );
  }
}
