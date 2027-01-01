import '../models/course.dart';

const List<Course> sampleCourses = [
  // These assessment maxima are sample schemes. Set each course from its
  // lecturer's published assessment criteria; use 85% for applied/lab attendance.
  Course(
    courseCode: 'ITCS312',
    courseName: 'Mobile Application Development',
    instructor: 'Dr. Mohammed',
    creditHours: 3,
    schedule: 'Sunday - 09:00 AM - 12:00 PM',
    assignmentMax: 20,
    midtermMax: 30,
    finalExamMax: 50,
    requiredAttendancePercent: 80,
  ),
  Course(
    courseCode: 'ITCS301',
    courseName: 'Database Systems',
    instructor: 'Dr. Mohammed',
    creditHours: 3,
    schedule: 'Monday - 10:00 AM - 02:00 PM',
    assignmentMax: 20,
    midtermMax: 30,
    finalExamMax: 50,
    requiredAttendancePercent: 80,
  ),
  Course(
    courseCode: 'ITCS305',
    courseName: 'Web Development',
    instructor: 'Dr. Mohammed',
    creditHours: 3,
    schedule: 'Tuesday - 11:00 AM - 03:00 PM',
    assignmentMax: 20,
    midtermMax: 30,
    finalExamMax: 50,
    requiredAttendancePercent: 80,
  ),
  Course(
    courseCode: 'ITCS310',
    courseName: 'Software Engineering',
    instructor: 'Dr. Mohammed',
    creditHours: 3,
    schedule: 'Wednesday - 09:00 AM - 12:00 PM',
    assignmentMax: 20,
    midtermMax: 30,
    finalExamMax: 50,
    requiredAttendancePercent: 80,
  ),
  Course(
    courseCode: 'ITCS315',
    courseName: 'Computer Networks',
    instructor: 'Dr. Mustafa',
    creditHours: 3,
    schedule: 'Thursday - 10:00 AM - 02:00 PM',
    assignmentMax: 20,
    midtermMax: 30,
    finalExamMax: 50,
    requiredAttendancePercent: 80,
  ),
  Course(
    courseCode: 'ITCS320',
    courseName: 'Artificial Intelligence',
    instructor: 'Dr. Dilan',
    creditHours: 3,
    schedule: 'Sunday - 12:00 PM - 03:00 PM',
    assignmentMax: 20,
    midtermMax: 30,
    finalExamMax: 50,
    requiredAttendancePercent: 80,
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
