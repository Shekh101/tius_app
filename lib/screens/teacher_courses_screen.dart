import 'package:flutter/material.dart';
import '../data/sample_courses.dart';
import '../data/sample_students.dart';
import '../models/course.dart';
import '../widgets/course_card.dart';

class TeacherCoursesScreen extends StatelessWidget {
  const TeacherCoursesScreen({
    super.key,
    required this.teacherName,
  });

  final String teacherName;

  final Color maroon = const Color(0xFF780A3D);

  @override
  Widget build(BuildContext context) {
    final List<Course> teacherCourses = coursesForTeacher(teacherName);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4F6),
      appBar: AppBar(
        title: const Text(
          'My Courses',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: maroon,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, $teacherName',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Your assigned teaching courses',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: maroon,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.menu_book,
                    color: Colors.white,
                    size: 35,
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Assigned Courses',
                        style: TextStyle(color: Colors.white70),
                      ),
                      Text(
                        '${teacherCourses.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Course List',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: teacherCourses.isEmpty
                  ? const Center(
                      child: Text(
                        'No courses assigned yet.',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: teacherCourses.length,
                      itemBuilder: (context, index) {
                        final course = teacherCourses[index];
                        final int studentCount =
                            studentsInCourse(course.courseCode).length;

                        return CourseCard(
                          course: course,
                          extraInfo: '$studentCount Enrolled Students',
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
