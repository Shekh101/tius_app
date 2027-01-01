import '../models/course.dart';

const int semesterWeekCount = 14;
const double theoreticalAttendanceRequirement = 80;
const double appliedAttendanceRequirement = 85;

final Map<String, Map<String, int>> attendanceSummary = {
  '202400123_ITCS312': {'present': 13, 'absent': 1, 'late': 0},
  '202400123_ITCS301': {'present': 11, 'absent': 3, 'late': 0},
  '202400123_ITCS305': {'present': 14, 'absent': 0, 'late': 0},
  '202400123_ITCS310': {'present': 12, 'absent': 2, 'late': 0},
  '202400123_ITCS315': {'present': 10, 'absent': 4, 'late': 0},
  '202400123_ITCS320': {'present': 13, 'absent': 1, 'late': 0},
  '202400124_ITCS312': {'present': 12, 'absent': 1, 'late': 1},
  '202400125_ITCS312': {'present': 9, 'absent': 4, 'late': 1},
  '202400126_ITCS301': {'present': 13, 'absent': 0, 'late': 1},
  '202400127_ITCS301': {'present': 10, 'absent': 3, 'late': 1},
  '202400128_ITCS305': {'present': 14, 'absent': 0, 'late': 0},
  '202400129_ITCS305': {'present': 11, 'absent': 2, 'late': 1},
  '202400130_ITCS310': {'present': 12, 'absent': 1, 'late': 1},
  '202400131_ITCS310': {'present': 8, 'absent': 5, 'late': 1},
};

final Map<String, String> weeklyAttendance = _createInitialWeeklyAttendance();

Map<String, String> _createInitialWeeklyAttendance() {
  final Map<String, String> records = {};

  for (final entry in attendanceSummary.entries) {
    final int separator = entry.key.indexOf('_');
    final String studentId = entry.key.substring(0, separator);
    final String courseCode = entry.key.substring(separator + 1);
    int week = 1;

    for (final status in ['Present', 'Late', 'Absent']) {
      final int count = entry.value[status.toLowerCase()] ?? 0;
      for (int i = 0; i < count && week <= semesterWeekCount; i++) {
        records[weeklyAttendanceKey(studentId, courseCode, week)] = status;
        week++;
      }
    }
  }

  return records;
}

String weeklyAttendanceKey(String studentId, String courseCode, int week) {
  return '${studentId}_${courseCode}_week$week';
}

String? getWeeklyAttendance(String studentId, String courseCode, int week) {
  return weeklyAttendance[weeklyAttendanceKey(studentId, courseCode, week)];
}

void clearWeeklyAttendance(String studentId, String courseCode, int week) {
  final String weekKey = weeklyAttendanceKey(studentId, courseCode, week);
  final String? previousStatus = weeklyAttendance.remove(weekKey);
  if (previousStatus == null) return;

  final Map<String, int>? summary =
      attendanceSummary[attendanceKey(studentId, courseCode)];
  if (summary == null) return;

  final String field = previousStatus.toLowerCase();
  summary[field] = (summary[field] ?? 0) - 1;
}

String attendanceKey(String studentId, String courseCode) {
  return '${studentId}_$courseCode';
}

Map<String, int> getAttendanceSummary(String studentId, String courseCode) {
  return attendanceSummary[attendanceKey(studentId, courseCode)] ??
      {'present': 0, 'absent': 0, 'late': 0};
}

int totalClasses(Map<String, int> summary) {
  return summary['present']! + summary['absent']! + summary['late']!;
}

int maximumAllowedAbsences(Course course) {
  final int requiredSessions =
      (semesterWeekCount * course.requiredAttendancePercent / 100).ceil();
  return semesterWeekCount - requiredSessions;
}

bool meetsAttendanceRequirement(
  Map<String, int> summary,
  Course course,
) {
  return summary['absent']! <= maximumAllowedAbsences(course);
}

double attendancePercentage(Map<String, int> summary) {
  final int total = totalClasses(summary);
  if (total == 0) {
    return 0;
  }
  return (summary['present']! + summary['late']!) / total * 100;
}

double overallAttendance(String studentId, List<Course> courses) {
  int attended = 0;
  int total = 0;

  for (final course in courses) {
    final summary = getAttendanceSummary(studentId, course.courseCode);
    attended += summary['present']! + summary['late']!;
    total += totalClasses(summary);
  }

  if (total == 0) {
    return 0;
  }

  return attended / total * 100;
}

void recordAttendance(
  String studentId,
  String courseCode,
  int week,
  String status,
) {
  final String key = attendanceKey(studentId, courseCode);
  final Map<String, int> summary =
      attendanceSummary[key] ?? {'present': 0, 'absent': 0, 'late': 0};
  final String weekKey = weeklyAttendanceKey(studentId, courseCode, week);
  final String? previousStatus = weeklyAttendance[weekKey];
  if (previousStatus == status) return;

  if (previousStatus != null) {
    final String previousField = previousStatus.toLowerCase();
    summary[previousField] = (summary[previousField] ?? 0) - 1;
  }

  final String field = status.toLowerCase();
  summary[field] = (summary[field] ?? 0) + 1;
  attendanceSummary[key] = summary;
  weeklyAttendance[weekKey] = status;
}
