import 'package:flutter/material.dart';
import '../models/course.dart';

class TeacherCoursesScreen extends StatelessWidget {
  const TeacherCoursesScreen({
    super.key,
    required this.teacherName,
  });

  final String teacherName;

  final List<Course> teacherCourses = const [
    Course(
      courseCode: 'ITCS312',
      courseName: 'Mobile Application Development',
      instructor: 'Dr. Mohammed',
      creditHours: 3,
      schedule: 'Sunday - 09:00 AM',
    ),
    Course(
      courseCode: 'ITCS301',
      courseName: 'Database Systems',
      instructor: 'Dr. Mohammed',
      creditHours: 3,
      schedule: 'Monday - 10:00 AM',
    ),
    Course(
      courseCode: 'ITCS305',
      courseName: 'Web Development',
      instructor: 'Dr. Mohammed',
      creditHours: 3,
      schedule: 'Tuesday - 11:00 AM',
    ),
    Course(
      courseCode: 'ITCS310',
      courseName: 'Software Engineering',
      instructor: 'Dr. Mohammed',
      creditHours: 3,
      schedule: 'Wednesday - 09:00 AM',
    ),
  ];

  final Color maroon = const Color(0xFF780A3D);

  @override
  Widget build(BuildContext context) {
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

            // Total Courses Card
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
                        style: TextStyle(
                          color: Colors.white70,
                        ),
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

            // Course List
            Expanded(
              child: ListView.builder(
                itemCount: teacherCourses.length,

                itemBuilder: (context, index) {
                  final course = teacherCourses[index];

                  return Card(
                    color: Colors.white,
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 14),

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
                                    const Color(0xFFFCEAF1),
                                child: Icon(
                                  Icons.book,
                                  color: maroon,
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Text(
                                  course.courseName,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 15),

                          Text(
                            'Course Code: ${course.courseCode}',
                            style: const TextStyle(
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 7),

                          Text(
                            'Credit Hours: ${course.creditHours}',
                          ),

                          const SizedBox(height: 7),

                          Row(
                            children: [
                              const Icon(
                                Icons.access_time,
                                size: 18,
                                color: Colors.grey,
                              ),

                              const SizedBox(width: 6),

                              Expanded(
                                child: Text(course.schedule),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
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