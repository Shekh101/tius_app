import 'package:flutter/material.dart';
import '../data/helpers.dart';
import '../models/course.dart';
import '../theme/app_theme.dart';

class CourseCard extends StatelessWidget {
  final Course course;
  final String? extraInfo;

  const CourseCard({
    super.key,
    required this.course,
    this.extraInfo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                course.courseCode,
                style: const TextStyle(
                  color: AppTheme.maroon,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const Icon(
                Icons.menu_book,
                color: AppTheme.gold,
                size: 25,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            course.courseName,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          _buildInfoRow(Icons.person_outline, course.instructor),
          const SizedBox(height: 10),
          _buildInfoRow(
            Icons.school_outlined,
            '${course.creditHours} Credit Hours',
          ),
          const SizedBox(height: 10),
          _buildInfoRow(Icons.access_time, course.schedule),
          if (extraInfo != null) ...[
            const SizedBox(height: 10),
            _buildInfoRow(Icons.people_outline, extraInfo!),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: Colors.grey,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.black54),
          ),
        ),
      ],
    );
  }
}

class UpcomingClassCard extends StatelessWidget {
  final Course course;

  const UpcomingClassCard({
    super.key,
    required this.course,
  });

  @override
  Widget build(BuildContext context) {
    final String dayLabel = classDayLabel(course);
    final bool isToday = dayLabel == 'Today';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.access_time,
            color: AppTheme.maroon,
            size: 30,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.courseName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(
                  '${course.courseCode} • ${classTime(course)}',
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: isToday ? AppTheme.gold : AppTheme.lightMaroon,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              dayLabel,
              style: TextStyle(
                color: isToday ? Colors.white : AppTheme.maroon,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
