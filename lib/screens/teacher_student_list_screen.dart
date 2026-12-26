import 'package:flutter/material.dart';

class TeacherStudentListScreen extends StatefulWidget {
  const TeacherStudentListScreen({super.key});

  @override
  State<TeacherStudentListScreen> createState() =>
      _TeacherStudentListScreenState();
}

class _TeacherStudentListScreenState
    extends State<TeacherStudentListScreen> {
  final Color maroon = const Color(0xFF780A3D);

  String selectedCourse = 'ITCS312';

  final List<Map<String, dynamic>> courses = [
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
      {
        'name': 'Ahmed Mohammed',
        'id': '202400123',
        'department': 'Computer Science',
      },
      {
        'name': 'Sara Ali',
        'id': '202400124',
        'department': 'Computer Science',
      },
      {
        'name': 'Omar Hassan',
        'id': '202400125',
        'department': 'Information Technology',
      },
    ],
    'ITCS301': [
      {
        'name': 'Dilan Karim',
        'id': '202400126',
        'department': 'Computer Science',
      },
      {
        'name': 'Aram Ahmed',
        'id': '202400127',
        'department': 'Information Technology',
      },
    ],
    'ITCS305': [
      {
        'name': 'Lana Mustafa',
        'id': '202400128',
        'department': 'Software Engineering',
      },
      {
        'name': 'Kawa Ali',
        'id': '202400129',
        'department': 'Computer Science',
      },
    ],
    'ITCS310': [
      {
        'name': 'Rojin Mohammed',
        'id': '202400130',
        'department': 'Software Engineering',
      },
      {
        'name': 'Haval Omar',
        'id': '202400131',
        'department': 'Computer Science',
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final selectedStudents = studentsByCourse[selectedCourse] ?? [];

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

      body: Padding(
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
              style: TextStyle(
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 20),

            // Course Dropdown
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
                value: selectedCourse,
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

            // Course Information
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
                    courses.firstWhere(
                      (course) =>
                          course['code'] == selectedCourse,
                    )['name']!,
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
                        '${selectedStudents.length} Enrolled Students',
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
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

            // Student List
            Expanded(
              child: ListView.builder(
                itemCount: selectedStudents.length,

                itemBuilder: (context, index) {
                  final student = selectedStudents[index];

                  return Card(
                    color: Colors.white,
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),

                      leading: CircleAvatar(
                        backgroundColor:
                            const Color(0xFFF7EAF0),
                        child: Icon(
                          Icons.person,
                          color: maroon,
                        ),
                      ),

                      title: Text(
                        student['name']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text('ID: ${student['id']}'),

                            const SizedBox(height: 4),

                            Text(student['department']!),
                          ],
                        ),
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