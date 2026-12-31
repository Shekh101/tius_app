import 'package:flutter/material.dart';
import '../data/helpers.dart';
import '../data/sample_assignments.dart';
import '../data/sample_attendance.dart';
import '../data/sample_courses.dart';
import '../data/sample_grades.dart';
import '../models/course.dart';
import '../theme/app_theme.dart';
import '../widgets/course_card.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/dashboard_card.dart';
import '../widgets/navigation_menu.dart';
import 'academic_screen.dart';
import 'announcements_screen.dart';
import 'assignments_screen.dart';
import 'attendance_screen.dart';
import 'courses_screen.dart';
import 'exams_screen.dart';
import 'grades_screen.dart';
import 'notifications_screen.dart';
import 'schedule_screen.dart';
import 'student_profile_screen.dart';

class StudentDashboard extends StatefulWidget {
  final String studentId;
  final String studentName;

  const StudentDashboard({
    super.key,
    required this.studentId,
    required this.studentName,
  });

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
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
    final double gpa = calculateGpa(widget.studentId);
    final double attendance =
        overallAttendance(widget.studentId, sampleCourses);
    final int pendingAssignments = pendingAssignmentsCount();
    final List<Course> upcomingClasses =
        sortByNextClass(sampleCourses).take(3).toList();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'TIU Student Portal',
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
              'Hello, ${widget.studentName} 👋',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.maroon,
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
            _buildSectionTitle('Academic Overview'),
            DashboardOverview(
              cards: [
                DashboardCard(
                  title: 'Courses',
                  value: '${sampleCourses.length}',
                  icon: Icons.menu_book,
                ),
                DashboardCard(
                  title: 'GPA',
                  value: gpa.toStringAsFixed(2),
                  icon: Icons.grade,
                ),
                DashboardCard(
                  title: 'Attendance',
                  value: '${attendance.toStringAsFixed(0)}%',
                  icon: Icons.calendar_month,
                ),
                DashboardCard(
                  title: 'Assignments Due',
                  value: '$pendingAssignments',
                  icon: Icons.assignment,
                ),
              ],
            ),
            const SizedBox(height: 30),
            _buildSectionTitle('Quick Access'),
            NavigationMenuItem(
              title: 'My Profile',
              subtitle: 'View your personal and academic information',
              icon: Icons.person,
              onTap: () {
                openScreen(const StudentProfileScreen());
              },
            ),
            NavigationMenuItem(
              title: 'My Courses',
              subtitle: 'View your enrolled courses',
              icon: Icons.menu_book,
              onTap: () {
                openScreen(const CoursesScreen());
              },
            ),
            NavigationMenuItem(
              title: 'My Schedule',
              subtitle: 'View your weekly timetable',
              icon: Icons.calendar_month,
              onTap: () {
                openScreen(const ScheduleScreen());
              },
            ),
            NavigationMenuItem(
              title: 'My Grades',
              subtitle: 'View your academic results',
              icon: Icons.grade,
              onTap: () {
                openScreen(GradesScreen(studentId: widget.studentId));
              },
            ),
            NavigationMenuItem(
              title: 'Attendance',
              subtitle: 'Check your attendance records',
              icon: Icons.fact_check,
              onTap: () {
                openScreen(AttendanceScreen(studentId: widget.studentId));
              },
            ),
            NavigationMenuItem(
              title: 'Exams',
              subtitle: 'View your midterm and final exam timetable',
              icon: Icons.event_note,
              onTap: () {
                openScreen(const ExamsScreen());
              },
            ),
            NavigationMenuItem(
              title: 'Academic Information',
              subtitle: 'GPA, credits, program and grading scale',
              icon: Icons.account_balance,
              onTap: () {
                openScreen(AcademicScreen(studentId: widget.studentId));
              },
            ),
            NavigationMenuItem(
              title: 'Assignments',
              subtitle: 'View and track your assignments',
              icon: Icons.assignment,
              onTap: () {
                openScreen(const AssignmentsScreen());
              },
            ),
            NavigationMenuItem(
              title: 'Announcements',
              subtitle: 'Stay updated with university news',
              icon: Icons.campaign,
              onTap: () {
                openScreen(const AnnouncementsScreen());
              },
            ),
            NavigationMenuItem(
              title: 'Notifications',
              subtitle: 'View your latest notifications',
              icon: Icons.notifications,
              onTap: () {
                openScreen(const NotificationsScreen());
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
