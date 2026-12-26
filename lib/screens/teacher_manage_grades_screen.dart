import 'package:flutter/material.dart';

class TeacherManageGradesScreen extends StatefulWidget {
  const TeacherManageGradesScreen({super.key});

  @override
  State<TeacherManageGradesScreen> createState() =>
      _TeacherManageGradesScreenState();
}

class _TeacherManageGradesScreenState
    extends State<TeacherManageGradesScreen> {
  final Color maroon = const Color(0xFF780A3D);

  final TextEditingController assignmentController =
      TextEditingController();

  final TextEditingController midtermController =
      TextEditingController();

  final TextEditingController finalController =
      TextEditingController();

  String selectedCourse = 'ITCS312';
  String? selectedStudent;

  double? totalMark;
  String? letterGrade;
  String? result;

  final List<Map<String, String>> courses = [
    {
      'code': 'ITCS312',
      'name': 'Mobile Application Development',
    },
    {
      'code': 'ITCS301',
      'name': 'Database Systems',
    },
    {
      'code': 'ITCS305',
      'name': 'Web Development',
    },
    {
      'code': 'ITCS310',
      'name': 'Software Engineering',
    },
  ];

  final Map<String, List<Map<String, String>>> studentsByCourse = {
    'ITCS312': [
      {'id': '202400123', 'name': 'Ahmed Mohammed'},
      {'id': '202400124', 'name': 'Sara Ali'},
      {'id': '202400125', 'name': 'Omar Hassan'},
    ],
    'ITCS301': [
      {'id': '202400126', 'name': 'Dilan Karim'},
      {'id': '202400127', 'name': 'Aram Ahmed'},
    ],
    'ITCS305': [
      {'id': '202400128', 'name': 'Lana Mustafa'},
      {'id': '202400129', 'name': 'Kawa Ali'},
    ],
    'ITCS310': [
      {'id': '202400130', 'name': 'Rojin Mohammed'},
      {'id': '202400131', 'name': 'Haval Omar'},
    ],
  };

  @override
  void dispose() {
    assignmentController.dispose();
    midtermController.dispose();
    finalController.dispose();
    super.dispose();
  }

  void calculateGrade() {
    final assignment =
        double.tryParse(assignmentController.text);

    final midterm =
        double.tryParse(midtermController.text);

    final finalExam =
        double.tryParse(finalController.text);

    if (selectedStudent == null) {
      showMessage('Please select a student.');
      return;
    }

    if (assignment == null ||
        midterm == null ||
        finalExam == null) {
      showMessage('Please enter all three marks.');
      return;
    }

    if (assignment < 0 || assignment > 20) {
      showMessage('Assignment mark must be between 0 and 20.');
      return;
    }

    if (midterm < 0 || midterm > 30) {
      showMessage('Midterm mark must be between 0 and 30.');
      return;
    }

    if (finalExam < 0 || finalExam > 50) {
      showMessage('Final exam mark must be between 0 and 50.');
      return;
    }

    final total = assignment + midterm + finalExam;

    String grade;

    if (total >= 90) {
      grade = 'A';
    } else if (total >= 80) {
      grade = 'B';
    } else if (total >= 70) {
      grade = 'C';
    } else if (total >= 60) {
      grade = 'D';
    } else {
      grade = 'F';
    }

    setState(() {
      totalMark = total;
      letterGrade = grade;
      result = total >= 60 ? 'Passed' : 'Failed';
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: maroon,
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
    final students = studentsByCourse[selectedCourse] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4F6),

      appBar: AppBar(
        title: const Text(
          'Manage Grades',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: maroon,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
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
              'Select a course and student to enter their marks.',
              style: TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 20),

            // Select Course
            _buildSectionTitle('Select Course'),

            const SizedBox(height: 8),

            _buildDropdown(
              value: selectedCourse,
              items: courses.map((course) {
                return DropdownMenuItem<String>(
                  value: course['code'],
                  child: Text(course['code']!),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCourse = value!;
                  selectedStudent = null;
                  totalMark = null;
                  letterGrade = null;
                  result = null;
                });

                assignmentController.clear();
                midtermController.clear();
                finalController.clear();
              },
            ),

            const SizedBox(height: 20),

            // Select Student
            _buildSectionTitle('Select Student'),

            const SizedBox(height: 8),

            _buildDropdown(
              value: selectedStudent,
              hint: 'Choose a student',
              items: students.map((student) {
                return DropdownMenuItem<String>(
                  value: student['id'],
                  child: Text(student['name']!),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedStudent = value;
                  totalMark = null;
                  letterGrade = null;
                  result = null;
                });

                assignmentController.clear();
                midtermController.clear();
                finalController.clear();
              },
            ),

            const SizedBox(height: 25),

            // Grade Entry
            _buildSectionTitle('Enter Student Marks'),

            const SizedBox(height: 15),

            _buildMarkField(
              title: 'Assignment Mark',
              subtitle: 'Maximum mark: 20',
              controller: assignmentController,
              icon: Icons.assignment,
            ),

            const SizedBox(height: 15),

            _buildMarkField(
              title: 'Midterm Exam',
              subtitle: 'Maximum mark: 30',
              controller: midtermController,
              icon: Icons.edit_note,
            ),

            const SizedBox(height: 15),

            _buildMarkField(
              title: 'Final Exam',
              subtitle: 'Maximum mark: 50',
              controller: finalController,
              icon: Icons.school,
            ),

            const SizedBox(height: 25),

            // Calculate Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: calculateGrade,
                icon: const Icon(Icons.calculate),
                label: const Text(
                  'Calculate Grade',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: maroon,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Clear Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton.icon(
                onPressed: clearGrades,
                icon: const Icon(Icons.refresh),
                label: const Text('Clear Marks'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: maroon,
                  side: BorderSide(color: maroon),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Grade Result
            if (totalMark != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: const Color(0xFF780A3D),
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
                      '${totalMark!.toStringAsFixed(1)} / 100',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: maroon,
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
                        color: result == 'Passed'
                            ? Colors.green.shade100
                            : Colors.red.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        result!,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: result == 'Passed'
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

  // Section Title
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // Dropdown
  Widget _buildDropdown({
    required String? value,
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
        value: value,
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

  // Mark Input Field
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
            color: maroon,
            size: 28,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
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
                fillColor: const Color(0xFFF7F4F6),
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