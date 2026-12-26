import 'package:flutter/material.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  final List<Map<String, dynamic>> attendanceRecords = const [
    {
      'courseCode': 'ITCS312',
      'courseName': 'Mobile Application Development',
      'total': 20,
      'present': 19,
      'absent': 1,
    },
    {
      'courseCode': 'ITCS301',
      'courseName': 'Database Systems',
      'total': 20,
      'present': 17,
      'absent': 3,
    },
    {
      'courseCode': 'ITCS305',
      'courseName': 'Web Development',
      'total': 20,
      'present': 20,
      'absent': 0,
    },
    {
      'courseCode': 'ITCS310',
      'courseName': 'Software Engineering',
      'total': 20,
      'present': 18,
      'absent': 2,
    },
    {
      'courseCode': 'ITCS315',
      'courseName': 'Computer Networks',
      'total': 20,
      'present': 16,
      'absent': 4,
    },
    {
      'courseCode': 'ITCS320',
      'courseName': 'Artificial Intelligence',
      'total': 20,
      'present': 19,
      'absent': 1,
    },
  ];

  double calculatePercentage(Map<String, dynamic> record) {
    return (record['present'] / record['total']) * 100;
  }

  @override
  Widget build(BuildContext context) {
    int totalClasses = 0;
    int totalPresent = 0;
    int totalAbsent = 0;

    for (var record in attendanceRecords) {
      totalClasses += record['total'] as int;
      totalPresent += record['present'] as int;
      totalAbsent += record['absent'] as int;
    }

    double overallPercentage =
        (totalPresent / totalClasses) * 100;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Attendance'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Attendance overview
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: const Color(0xFF780A3D),
                borderRadius: BorderRadius.circular(16),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    'Overall Attendance',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '${overallPercentage.toStringAsFixed(1)}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  LinearProgressIndicator(
                    value: overallPercentage / 100,
                    backgroundColor: Colors.white24,
                    color: const Color(0xFFE6A323),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    overallPercentage >= 75
                        ? 'Your attendance is good!'
                        : 'Your attendance needs improvement.',
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Attendance statistics
            Row(
              children: [

                Expanded(
                  child: _buildStatCard(
                    'Total Classes',
                    totalClasses.toString(),
                    Icons.menu_book,
                    Colors.blue,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: _buildStatCard(
                    'Present',
                    totalPresent.toString(),
                    Icons.check_circle,
                    Colors.green,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: _buildStatCard(
                    'Absent',
                    totalAbsent.toString(),
                    Icons.cancel,
                    Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'Course Attendance',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Attendance records
            Expanded(
              child: ListView.builder(
                itemCount: attendanceRecords.length,

                itemBuilder: (context, index) {

                  final record = attendanceRecords[index];

                  double percentage =
                      calculatePercentage(record);

                  Color statusColor =
                      percentage >= 75
                          ? Colors.green
                          : Colors.red;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),

                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            record['courseName'],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            record['courseCode'],
                            style: const TextStyle(
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 15),

                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [

                              Text(
                                'Present: ${record['present']}',
                              ),

                              Text(
                                'Absent: ${record['absent']}',
                              ),

                              Text(
                                '${percentage.toStringAsFixed(0)}%',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: statusColor,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          LinearProgressIndicator(
                            value: percentage / 100,
                            backgroundColor: Colors.grey.shade200,
                            color: statusColor,
                            minHeight: 7,
                            borderRadius:
                                BorderRadius.circular(10),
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

  // Reusable statistics card
  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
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
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}