import 'package:flutter/material.dart';
import '../data/sample_courses.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Schedule'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Weekly Timetable',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Your enrolled classes and their schedules',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: sampleCourses.length,

                itemBuilder: (context, index) {

                  final course = sampleCourses[index];

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),

                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFF780A3D),
                        child: Icon(
                          Icons.calendar_today,
                          color: Colors.white,
                        ),
                      ),

                      title: Text(
                        course.courseName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 5),

                          Text(course.courseCode),

                          Text(course.instructor),

                          Text(
                            course.schedule,
                            style: const TextStyle(
                              color: Color(0xFF780A3D),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),

                      isThreeLine: true,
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