import 'package:flutter/material.dart';
import '../data/helpers.dart';
import '../data/sample_courses.dart';
import '../data/sample_exams.dart';
import '../models/exam.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_app_bar.dart';

class ExamsScreen extends StatefulWidget {
  const ExamsScreen({super.key});

  @override
  State<ExamsScreen> createState() => _ExamsScreenState();
}

class _ExamsScreenState extends State<ExamsScreen> {
  String selectedType = 'All';

  final List<String> examTypes = ['All', 'Midterm', 'Final'];

  List<Exam> get filteredExams {
    if (selectedType == 'All') {
      return examList;
    }
    return examList.where((exam) => exam.examType == selectedType).toList();
  }

  Exam? get nextExam {
    for (final exam in examList) {
      if (daysFromToday(exam.date) >= 0) {
        return exam;
      }
    }
    return null;
  }

  String daysLabel(DateTime date) {
    final int days = daysFromToday(date);
    if (days < 0) return 'Completed';
    if (days == 0) return 'Today';
    if (days == 1) return 'Tomorrow';
    return 'In $days days';
  }

  @override
  Widget build(BuildContext context) {
    final List<Exam> exams = filteredExams;
    final Exam? upcoming = nextExam;

    return Scaffold(
      appBar: const CustomAppBar(title: 'My Exams'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.maroon,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.event_available,
                    color: Colors.white,
                    size: 35,
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: upcoming == null
                        ? const Text(
                            'No upcoming exams',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Next Exam',
                                style: TextStyle(color: Colors.white70),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                findCourse(upcoming.courseCode).courseName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                '${upcoming.examType} • ${formatDate(upcoming.date)} • ${daysLabel(upcoming.date)}',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Wrap(
              spacing: 8,
              children: [
                for (final type in examTypes)
                  ChoiceChip(
                    label: Text(type),
                    selected: selectedType == type,
                    selectedColor: AppTheme.maroon,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: selectedType == type
                          ? Colors.white
                          : AppTheme.maroon,
                      fontWeight: FontWeight.bold,
                    ),
                    onSelected: (selected) {
                      setState(() {
                        selectedType = type;
                      });
                    },
                  ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: exams.length,
              itemBuilder: (context, index) {
                return _buildExamCard(exams[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExamCard(Exam exam) {
    final course = findCourse(exam.courseCode);
    final String status = daysLabel(exam.date);
    final bool isCompleted = status == 'Completed';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 60,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.lightMaroon,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    '${exam.date.day}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.maroon,
                    ),
                  ),
                  Text(
                    monthNames[exam.date.month - 1].substring(0, 3),
                    style: const TextStyle(color: AppTheme.maroon),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.courseName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${course.courseCode} • ${exam.examType} Exam',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          size: 15, color: Colors.grey),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          exam.time,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 15, color: Colors.grey),
                      const SizedBox(width: 5),
                      Text(
                        exam.room,
                        style: const TextStyle(fontSize: 12),
                      ),
                      const Spacer(),
                      Text(
                        status,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: isCompleted ? Colors.grey : AppTheme.gold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
