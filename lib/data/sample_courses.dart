import '../models/course.dart';

const List<Course> sampleCourses = [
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
  Course(
    courseCode: 'ITCS315',
    courseName: 'Computer Networks',
    instructor: 'Dr. Mustafa',
    creditHours: 3,
    schedule: 'Thursday - 10:00 AM',
  ),
  Course(
    courseCode: 'ITCS320',
    courseName: 'Artificial Intelligence',
    instructor: 'Dr. Dilan',
    creditHours: 3,
    schedule: 'Sunday - 01:00 PM',
  ),
];

Course findCourse(String courseCode) {
  for (final course in sampleCourses) {
    if (course.courseCode == courseCode) {
      return course;
    }
  }
  return sampleCourses.first;
}

List<Course> coursesForTeacher(String teacherName) {
  return sampleCourses
      .where((course) => course.instructor == teacherName)
      .toList();
}
