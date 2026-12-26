import 'package:flutter/material.dart';

class TeacherAttendanceScreen extends StatefulWidget {
  const TeacherAttendanceScreen({super.key});

  @override
  State<TeacherAttendanceScreen> createState() =>
      _TeacherAttendanceScreenState();
}

class _TeacherAttendanceScreenState
    extends State<TeacherAttendanceScreen> {
  final Color maroon = const Color(0xFF780A3D);

  String selectedCourse = 'ITCS312';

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

  final Map<String, List<Map<String, dynamic>>> studentsByCourse = {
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

final Map<String, String> attendance = {};

  String getStudentKey(String courseCode, String studentId) {
    return '${courseCode}_$studentId';
  }

  String getAttendance(String studentId) {
    final key = getStudentKey(selectedCourse, studentId);
    return attendance[key] ?? 'Present';
  }

  void changeAttendance(String studentId, String status) {
    final key = getStudentKey(selectedCourse, studentId);

    setState(() {
      attendance[key] = status;
    });
  }

  void resetAttendance() {
    setState(() {
      for (final student in studentsByCourse[selectedCourse]!) {
        final key = getStudentKey(
          selectedCourse,
          student['id'],
        );

        attendance.remove(key);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Attendance has been reset.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final students = studentsByCourse[selectedCourse] ?? [];

    int presentCount = 0;
    int absentCount = 0;
    int lateCount = 0;

    for (final student in students) {
      final status = getAttendance(student['id']);

      if (status == 'Present') {
        presentCount++;
      } else if (status == 'Absent') {
        absentCount++;
      } else if (status == 'Late') {
        lateCount++;
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4F6),

      appBar: AppBar(
        title: const Text(
          'Attendance Management',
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
            const Text(
              'Manage Attendance',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Select a course and record student attendance.',
              style: TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 20),

            // Course Selection
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),

              child: DropdownButtonFormField<String>(
                value: selectedCourse,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Select Course',
                  border: InputBorder.none,
                ),

                items: courses.map((course) {
                  return DropdownMenuItem<String>(
                    value: course['code'],
                    child: Text(course['code']!),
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

            // Attendance Statistics
            Row(
              children: [
                Expanded(
                  child: _buildStatisticsCard(
                    'Present',
                    presentCount.toString(),
                    Colors.green,
                    Icons.check_circle,
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: _buildStatisticsCard(
                    'Absent',
                    absentCount.toString(),
                    Colors.red,
                    Icons.cancel,
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: _buildStatisticsCard(
                    'Late',
                    lateCount.toString(),
                    Colors.orange,
                    Icons.access_time,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Student List Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Student List',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                TextButton.icon(
                  onPressed: resetAttendance,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                  style: TextButton.styleFrom(
                    foregroundColor: maroon,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Students
            Expanded(
              child: ListView.builder(
                itemCount: students.length,

                itemBuilder: (context, index) {
                  final student = students[index];

                  final status = getAttendance(student['id']);

                  return Card(
                    color: Colors.white,
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(14),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor:
                                    const Color(0xFFF7EAF0),
                                child: Icon(
                                  Icons.person,
                                  color: maroon,
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      student['name'],
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      'ID: ${student['id']}',
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              _buildStatusBadge(status),
                            ],
                          ),

                          const SizedBox(height: 15),

                          const Text(
                            'Attendance Status',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Row(
                            children: [
                              _buildStatusButton(
                                'Present',
                                Colors.green,
                                status,
                                () {
                                  changeAttendance(
                                    student['id'],
                                    'Present',
                                  );
                                },
                              ),

                              const SizedBox(width: 6),

                              _buildStatusButton(
                                'Absent',
                                Colors.red,
                                status,
                                () {
                                  changeAttendance(
                                    student['id'],
                                    'Absent',
                                  );
                                },
                              ),

                              const SizedBox(width: 6),

                              _buildStatusButton(
                                'Late',
                                Colors.orange,
                                status,
                                () {
                                  changeAttendance(
                                    student['id'],
                                    'Late',
                                  );
                                },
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

  // Statistics Card
  Widget _buildStatisticsCard(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 15,
        horizontal: 8,
      ),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 25,
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  // Attendance Status Badge
  Widget _buildStatusBadge(String status) {
    Color color;

    if (status == 'Present') {
      color = Colors.green;
    } else if (status == 'Absent') {
      color = Colors.red;
    } else {
      color = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),

      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }

  // Attendance Buttons
  Widget _buildStatusButton(
    String title,
    Color color,
    String currentStatus,
    VoidCallback onPressed,
  ) {
    final isSelected = currentStatus == title;

    return Expanded(
      child: OutlinedButton(
        onPressed: onPressed,

        style: OutlinedButton.styleFrom(
          backgroundColor:
              isSelected ? color : Colors.white,

          foregroundColor:
              isSelected ? Colors.white : color,

          side: BorderSide(color: color),

          padding: const EdgeInsets.symmetric(
            vertical: 10,
          ),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(9),
          ),
        ),

        child: Text(
          title,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}