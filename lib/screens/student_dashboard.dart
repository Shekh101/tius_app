import 'package:flutter/material.dart';
import '../data/sample_assignments.dart';
import '../data/sample_attendance.dart';
import '../data/sample_courses.dart';
import '../data/sample_grades.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/dashboard_card.dart';
import '../widgets/navigation_menu.dart';
import '../widgets/quick_access_bottom_bar.dart';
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
      bottomNavigationBar: QuickAccessBottomBar(
        destinations: [
          QuickAccessDestination(
            label: 'Profile',
            icon: Icons.person,
            onTap: () => openScreen(const StudentProfileScreen()),
          ),
          QuickAccessDestination(
            label: 'Courses',
            icon: Icons.menu_book,
            onTap: () => openScreen(const CoursesScreen()),
          ),
          QuickAccessDestination(
            label: 'Schedule',
            icon: Icons.calendar_month,
            onTap: () => openScreen(const ScheduleScreen()),
          ),
          QuickAccessDestination(
            label: 'Grades',
            icon: Icons.grade,
            onTap: () => openScreen(GradesScreen(studentId: widget.studentId)),
          ),
          QuickAccessDestination(
            label: 'Attendance',
            icon: Icons.fact_check,
            onTap: () =>
                openScreen(AttendanceScreen(studentId: widget.studentId)),
          ),
          QuickAccessDestination(
            label: 'Exams',
            icon: Icons.event_note,
            onTap: () => openScreen(const ExamsScreen()),
          ),
          QuickAccessDestination(
            label: 'Academic',
            icon: Icons.account_balance,
            onTap: () =>
                openScreen(AcademicScreen(studentId: widget.studentId)),
          ),
          QuickAccessDestination(
            label: 'Tasks',
            icon: Icons.assignment,
            onTap: () => openScreen(const AssignmentsScreen()),
          ),
          QuickAccessDestination(
            label: 'News',
            icon: Icons.campaign,
            onTap: () => openScreen(const AnnouncementsScreen()),
          ),
          QuickAccessDestination(
            label: 'Alerts',
            icon: Icons.notifications,
            onTap: () => openScreen(const NotificationsScreen()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${widget.studentName}',
              style: const TextStyle(
                fontSize: 22,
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
            const SizedBox(height: 24),
            _buildSectionTitle('Notifications'),
            NavigationMenuItem(
              title: 'Notifications',
              subtitle: 'View your latest notifications',
              icon: Icons.notifications,
              onTap: () => openScreen(const NotificationsScreen()),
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
