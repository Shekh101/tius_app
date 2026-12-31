import '../models/course.dart';
import '../models/student.dart';

const List<Student> sampleStudents = [
  Student(
    id: '202400123',
    name: 'Ahmed Mohammed',
    department: 'Computer Science',
  ),
  Student(
    id: '202400124',
    name: 'Sara Ali',
    department: 'Computer Science',
  ),
  Student(
    id: '202400125',
    name: 'Omar Hassan',
    department: 'Information Technology',
  ),
  Student(
    id: '202400126',
    name: 'Dilan Karim',
    department: 'Computer Science',
  ),
  Student(
    id: '202400127',
    name: 'Aram Ahmed',
    department: 'Information Technology',
  ),
  Student(
    id: '202400128',
    name: 'Lana Mustafa',
    department: 'Software Engineering',
  ),
  Student(
    id: '202400129',
    name: 'Kawa Ali',
    department: 'Computer Science',
  ),
  Student(
    id: '202400130',
    name: 'Rojin Mohammed',
    department: 'Software Engineering',
  ),
  Student(
    id: '202400131',
    name: 'Haval Omar',
    department: 'Computer Science',
  ),
];

const Map<String, List<String>> courseEnrollments = {
  'ITCS312': ['202400123', '202400124', '202400125'],
  'ITCS301': ['202400123', '202400126', '202400127'],
  'ITCS305': ['202400123', '202400128', '202400129'],
  'ITCS310': ['202400123', '202400130', '202400131'],
  'ITCS315': ['202400123'],
  'ITCS320': ['202400123'],
};

Student findStudent(String studentId) {
  for (final student in sampleStudents) {
    if (student.id == studentId) {
      return student;
    }
  }
  return sampleStudents.first;
}

List<Student> studentsInCourse(String courseCode) {
  final List<String> studentIds = courseEnrollments[courseCode] ?? [];
  final List<Student> students = [];
  for (final id in studentIds) {
    students.add(findStudent(id));
  }
  return students;
}

int countStudentsInCourses(List<Course> courses) {
  final List<String> studentIds = [];
  for (final course in courses) {
    for (final student in studentsInCourse(course.courseCode)) {
      if (!studentIds.contains(student.id)) {
        studentIds.add(student.id);
      }
    }
  }
  return studentIds.length;
}
