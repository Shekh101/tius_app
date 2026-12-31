import 'package:flutter/material.dart';
import '../data/helpers.dart';
import '../data/sample_assignments.dart';
import '../data/sample_courses.dart';
import '../data/sample_students.dart';
import '../models/course.dart';
import '../theme/app_theme.dart';
import '../widgets/course_card.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/dashboard_card.dart';
import '../widgets/navigation_menu.dart';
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
    final List<Course> courses = coursesForTeacher(widget.teacherName);
    final List<String> courseCodes = [];
    int classesToday = 0;

    for (final course in courses) {
      courseCodes.add(course.courseCode);
      if (daysUntilClass(course) == 0) {
        classesToday++;
      }
    }

    final List<Course> upcomingClasses =
        sortByNextClass(courses).take(3).toList();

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${widget.teacherName} 👋',
              style: const TextStyle(
                fontSize: 24,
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
                DashboardCard(
                  title: 'Classes Today',
                  value: '$classesToday',
                  icon: Icons.calendar_today,
                ),
              ],
            ),
            const SizedBox(height: 30),
            _buildSectionTitle('Quick Access'),
            NavigationMenuItem(
              title: 'My Courses',
              subtitle: 'View your assigned courses',
              icon: Icons.menu_book,
              onTap: () {
                openScreen(
                  TeacherCoursesScreen(teacherName: widget.teacherName),
                );
              },
            ),
            NavigationMenuItem(
              title: 'Student List',
              subtitle: 'View your enrolled students',
              icon: Icons.people,
              onTap: () {
                openScreen(
                  TeacherStudentListScreen(teacherName: widget.teacherName),
                );
              },
            ),
            NavigationMenuItem(
              title: 'Manage Grades',
              subtitle: 'Enter and review student grades',
              icon: Icons.grade,
              onTap: () {
                openScreen(
                  TeacherManageGradesScreen(teacherName: widget.teacherName),
                );
              },
            ),
            NavigationMenuItem(
              title: 'Attendance',
              subtitle: 'Manage student attendance',
              icon: Icons.fact_check,
              onTap: () {
                openScreen(
                  TeacherAttendanceScreen(teacherName: widget.teacherName),
                );
              },
            ),
            NavigationMenuItem(
              title: 'Announcements',
              subtitle: 'Share news with your students',
              icon: Icons.campaign,
              onTap: () {
                openScreen(
                  TeacherAnnouncementsScreen(teacherName: widget.teacherName),
                );
              },
            ),
            const SizedBox(height: 25),
            _buildSectionTitle('Upcoming Classes'),
            for (final course in upcomingClasses)
              UpcomingClassCard(course: course),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
