import 'package:flutter/material.dart';
import '../data/sample_attendance.dart';
import '../data/sample_courses.dart';
import '../data/sample_grades.dart';
import '../data/sample_students.dart';
import '../models/course.dart';
import '../models/grade.dart';
import '../models/student.dart';

class TeacherStudentListScreen extends StatefulWidget {
  final String teacherName;

  const TeacherStudentListScreen({
    super.key,
    required this.teacherName,
  });

  @override
  State<TeacherStudentListScreen> createState() =>
      _TeacherStudentListScreenState();
}

class _TeacherStudentListScreenState extends State<TeacherStudentListScreen> {
  final Color maroon = const Color(0xFF780A3D);

  final TextEditingController searchController = TextEditingController();
  String searchText = '';

  late final List<Course> courses;
  late String selectedCourse;

  @override
  void initState() {
    super.initState();
    courses = coursesForTeacher(widget.teacherName);
    selectedCourse = courses.isEmpty ? '' : courses.first.courseCode;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Student> allStudents = studentsInCourse(selectedCourse);
    final String query = searchText.toLowerCase();
    final List<Student> selectedStudents = allStudents.where((student) {
      return student.name.toLowerCase().contains(query) ||
          student.id.contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4F6),
      appBar: AppBar(
        title: const Text(
          'Student List',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: maroon,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: courses.isEmpty
          ? const Center(child: Text('No courses assigned yet.'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Enrolled Students',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Select a course to view its students.',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonFormField<String>(
                      initialValue: selectedCourse,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Select Course',
                        border: InputBorder.none,
                      ),
                      items: courses.map((course) {
                        return DropdownMenuItem<String>(
                          value: course.courseCode,
                          child: Text(
                            '${course.courseCode} - ${course.courseName}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedCourse = value!;
                        });
                      },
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          selectedCourse,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          findCourse(selectedCourse).courseName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(
                              Icons.people,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${allStudents.length} Enrolled Students',
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: searchController,
                    onChanged: (value) {
                      setState(() {
                        searchText = value.trim();
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search by student name or ID',
                      prefixIcon: Icon(Icons.search, color: maroon),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Students',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (selectedStudents.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: Text(
                          'No students match your search.',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: selectedStudents.length,
                    itemBuilder: (context, index) {
                      return _buildStudentCard(selectedStudents[index]);
                    },
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildStudentCard(Student student) {
    final Grade? grade = findGrade(selectedCourse, student.id);
    final double attendance = attendancePercentage(
      getAttendanceSummary(student.id, selectedCourse),
    );

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFF7EAF0),
          child: Icon(
            Icons.person,
            color: maroon,
          ),
        ),
        title: Text(
          student.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ID: ${student.id}'),
              const SizedBox(height: 4),
              Text(student.department),
              const SizedBox(height: 4),
              Text('Attendance: ${attendance.toStringAsFixed(0)}%'),
            ],
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Grade',
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
            Text(
              grade == null ? '-' : grade.letterGrade,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: maroon,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
