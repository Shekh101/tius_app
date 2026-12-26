import 'package:flutter/material.dart';

class GradesScreen extends StatelessWidget {
  const GradesScreen({super.key});

  // Sample grades for the student
  final List<Map<String, dynamic>> grades = const [
    {
      'courseCode': 'ITCS312',
      'courseName': 'Mobile Application Development',
      'assignment': 18,
      'midterm': 27,
      'final': 45,
    },
    {
      'courseCode': 'ITCS301',
      'courseName': 'Database Systems',
      'assignment': 17,
      'midterm': 25,
      'final': 42,
    },
    {
      'courseCode': 'ITCS305',
      'courseName': 'Web Development',
      'assignment': 19,
      'midterm': 28,
      'final': 46,
    },
    {
      'courseCode': 'ITCS310',
      'courseName': 'Software Engineering',
      'assignment': 16,
      'midterm': 24,
      'final': 40,
    },
    {
      'courseCode': 'ITCS315',
      'courseName': 'Computer Networks',
      'assignment': 18,
      'midterm': 26,
      'final': 43,
    },
    {
      'courseCode': 'ITCS320',
      'courseName': 'Artificial Intelligence',
      'assignment': 19,
      'midterm': 29,
      'final': 47,
    },
  ];

  // Calculate total marks
  int calculateTotal(Map<String, dynamic> grade) {
    return grade['assignment'] +
        grade['midterm'] +
        grade['final'];
  }

  // Calculate letter grade
  String getLetterGrade(int total) {
    if (total >= 90) return 'A';
    if (total >= 80) return 'B';
    if (total >= 70) return 'C';
    if (total >= 60) return 'D';
    return 'F';
  }

  // Get grade color
  Color getGradeColor(String grade) {
    if (grade == 'A') return Colors.green;
    if (grade == 'B') return Colors.blue;
    if (grade == 'C') return Colors.orange;
    if (grade == 'D') return Colors.deepOrange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    int totalMarks = 0;

    for (var grade in grades) {
      totalMarks += calculateTotal(grade);
    }

    double average = totalMarks / grades.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Grades'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Academic performance overview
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
                    'Academic Performance',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    '${average.toStringAsFixed(1)}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    'Average across ${grades.length} courses',
                    style: const TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Course Results',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Display grades using ListView.builder
            Expanded(
              child: ListView.builder(
                itemCount: grades.length,

                itemBuilder: (context, index) {

                  final grade = grades[index];

                  int total = calculateTotal(grade);

                  String letter = getLetterGrade(total);

                  Color gradeColor = getGradeColor(letter);

                  return Card(
                    margin: const EdgeInsets.only(bottom: 15),

                    elevation: 2,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // Course information
                          Row(
                            children: [

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [

                                    Text(
                                      grade['courseName'],
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      grade['courseCode'],
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                padding: const EdgeInsets.all(12),

                                decoration: BoxDecoration(
                                  color: gradeColor.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(10),
                                ),

                                child: Text(
                                  letter,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: gradeColor,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 18),

                          // Individual marks
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [

                              _buildMark(
                                'Assignment',
                                grade['assignment'],
                                20,
                              ),

                              _buildMark(
                                'Midterm',
                                grade['midterm'],
                                30,
                              ),

                              _buildMark(
                                'Final',
                                grade['final'],
                                50,
                              ),
                            ],
                          ),

                          const SizedBox(height: 18),

                          const Divider(),

                          // Total result
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [

                              const Text(
                                'Total Marks',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),

                              Text(
                                '$total / 100',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: gradeColor,
                                ),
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

  // Reusable widget for displaying individual marks
  Widget _buildMark(String title, int mark, int maximum) {
    return Column(
      children: [

        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          '$mark/$maximum',
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}