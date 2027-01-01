import 'package:flutter/material.dart';
import '../data/sample_courses.dart';
import '../data/sample_grades.dart';
import '../data/sample_students.dart';
import '../models/course.dart';
import '../models/grade.dart';
import '../models/student.dart';
import '../theme/app_theme.dart';

class TeacherManageGradesScreen extends StatefulWidget {
  final String teacherName;

  const TeacherManageGradesScreen({
    super.key,
    required this.teacherName,
  });

  @override
  State<TeacherManageGradesScreen> createState() =>
      _TeacherManageGradesScreenState();
}

class _TeacherManageGradesScreenState extends State<TeacherManageGradesScreen> {
  final TextEditingController assignmentController = TextEditingController();
  final TextEditingController midtermController = TextEditingController();
  final TextEditingController finalController = TextEditingController();

  late final List<Course> courses;
  late String selectedCourse;
  String? selectedStudent;

  double? totalMark;
  String? letterGrade;
  String? result;

  @override
  void initState() {
    super.initState();
    courses = coursesForTeacher(widget.teacherName);
    selectedCourse = courses.isEmpty ? '' : courses.first.courseCode;
  }

  @override
  void dispose() {
    assignmentController.dispose();
    midtermController.dispose();
    finalController.dispose();
    super.dispose();
  }

  void loadExistingGrade(String? studentId) {
    if (studentId == null) {
      assignmentController.clear();
      midtermController.clear();
      finalController.clear();
      totalMark = null;
      letterGrade = null;
      result = null;
      return;
    }

    final Grade? existing = findGrade(selectedCourse, studentId);
    if (existing != null) {
      assignmentController.text = formatMark(existing.assignment);
      midtermController.text = formatMark(existing.midterm);
      finalController.text = formatMark(existing.finalExam);
      totalMark = existing.total;
      letterGrade = existing.letterGrade;
      result = gradeResultForStudent(existing);
    } else {
      assignmentController.clear();
      midtermController.clear();
      finalController.clear();
      totalMark = null;
      letterGrade = null;
      result = null;
    }
  }

  void calculateAndSaveGrade() {
    final Course course = findCourse(selectedCourse);
    final double? assignment = double.tryParse(assignmentController.text);
    final double? midterm = double.tryParse(midtermController.text);
    final double? finalExam = double.tryParse(finalController.text);

    if (selectedStudent == null) {
      showMessage('Please select a student.');
      return;
    }

    if (assignment == null || midterm == null || finalExam == null) {
      showMessage('Please enter all three marks.');
      return;
    }

    if (assignment < 0 || assignment > course.assignmentMax) {
      showMessage(
        'Assignment mark must be between 0 and ${formatMark(course.assignmentMax)}.',
      );
      return;
    }

    if (midterm < 0 || midterm > course.midtermMax) {
      showMessage(
        'Midterm mark must be between 0 and ${formatMark(course.midtermMax)}.',
      );
      return;
    }

    if (finalExam < 0 || finalExam > course.finalExamMax) {
      showMessage(
        'Final exam mark must be between 0 and ${formatMark(course.finalExamMax)}.',
      );
      return;
    }

    final Grade newGrade = Grade(
      courseCode: selectedCourse,
      studentId: selectedStudent!,
      assignment: assignment,
      midterm: midterm,
      finalExam: finalExam,
    );

    saveGrade(newGrade);

    setState(() {
      totalMark = newGrade.total;
      letterGrade = newGrade.letterGrade;
      result = gradeResultForStudent(newGrade);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Grade calculated and saved!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.maroon,
      ),
    );
  }

  void clearGrades() {
    assignmentController.clear();
    midtermController.clear();
    finalController.clear();

    setState(() {
      totalMark = null;
      letterGrade = null;
      result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Student> students = studentsInCourse(selectedCourse);
    final Course selectedCourseInfo = findCourse(selectedCourse);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Manage Grades',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppTheme.maroon,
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
                    'Student Grades',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Select a course and student to enter and save marks.',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 20),
                  _buildSectionTitle('Select Course'),
                  const SizedBox(height: 8),
                  _buildDropdown(
                    fieldKey: const ValueKey('course_dropdown'),
                    initialValue: selectedCourse,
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
                        selectedStudent = null;
                        loadExistingGrade(null);
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  _buildSectionTitle('Select Student'),
                  const SizedBox(height: 8),
                  _buildDropdown(
                    fieldKey: ValueKey('student_dropdown_$selectedCourse'),
                    initialValue: selectedStudent,
                    hint: 'Choose a student',
                    items: students.map((student) {
                      return DropdownMenuItem<String>(
                        value: student.id,
                        child: Text('${student.name} (${student.id})'),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedStudent = value;
                        loadExistingGrade(value);
                      });
                    },
                  ),
                  const SizedBox(height: 25),
                  _buildSectionTitle('Enter Student Marks'),
                  const SizedBox(height: 15),
                  _buildMarkField(
                    title: 'Assignment Mark',
                    subtitle:
                        'Maximum mark: ${formatMark(selectedCourseInfo.assignmentMax)}',
                    controller: assignmentController,
                    icon: Icons.assignment,
                  ),
                  const SizedBox(height: 15),
                  _buildMarkField(
                    title: 'Midterm Exam',
                    subtitle:
                        'Maximum mark: ${formatMark(selectedCourseInfo.midtermMax)}',
                    controller: midtermController,
                    icon: Icons.edit_note,
                  ),
                  const SizedBox(height: 15),
                  _buildMarkField(
                    title: 'Final Exam',
                    subtitle:
                        'Maximum mark: ${formatMark(selectedCourseInfo.finalExamMax)}',
                    controller: finalController,
                    icon: Icons.school,
                  ),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: calculateAndSaveGrade,
                      icon: const Icon(Icons.save),
                      label: const Text(
                        'Calculate & Save Grade',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.maroon,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: clearGrades,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Clear Marks'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.maroon,
                        side: const BorderSide(color: AppTheme.maroon),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  if (totalMark != null)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: AppTheme.maroon,
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'Grade Result',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Text(
                            '${formatMark(totalMark!)} / ${formatMark(selectedCourseInfo.totalAssessmentMarks)}',
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.maroon,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Letter Grade: $letterGrade',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: result != 'Failed'
                                  ? Colors.green.shade100
                                  : Colors.red.shade100,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              result!,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: result != 'Failed'
                                    ? Colors.green.shade800
                                    : Colors.red.shade800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildDropdown({
    required Key fieldKey,
    required String? initialValue,
    required List<DropdownMenuItem<String>> items,
    required ValueChanged<String?> onChanged,
    String? hint,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonFormField<String>(
        key: fieldKey,
        initialValue: initialValue,
        hint: hint == null ? null : Text(hint),
        decoration: const InputDecoration(
          border: InputBorder.none,
        ),
        isExpanded: true,
        items: items,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildMarkField({
    required String title,
    required String subtitle,
    required TextEditingController controller,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppTheme.maroon,
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 75,
            child: TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: '0',
                filled: true,
                fillColor: AppTheme.background,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 5,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
