import '../models/course.dart';

final Map<String, Map<String, int>> attendanceSummary = {
  '202400123_ITCS312': {'present': 19, 'absent': 1, 'late': 0},
  '202400123_ITCS301': {'present': 17, 'absent': 3, 'late': 0},
  '202400123_ITCS305': {'present': 20, 'absent': 0, 'late': 0},
  '202400123_ITCS310': {'present': 18, 'absent': 2, 'late': 0},
  '202400123_ITCS315': {'present': 16, 'absent': 4, 'late': 0},
  '202400123_ITCS320': {'present': 19, 'absent': 1, 'late': 0},
  '202400124_ITCS312': {'present': 18, 'absent': 1, 'late': 1},
  '202400125_ITCS312': {'present': 15, 'absent': 4, 'late': 1},
  '202400126_ITCS301': {'present': 19, 'absent': 0, 'late': 1},
  '202400127_ITCS301': {'present': 16, 'absent': 3, 'late': 1},
  '202400128_ITCS305': {'present': 20, 'absent': 0, 'late': 0},
  '202400129_ITCS305': {'present': 17, 'absent': 2, 'late': 1},
  '202400130_ITCS310': {'present': 18, 'absent': 1, 'late': 1},
  '202400131_ITCS310': {'present': 14, 'absent': 5, 'late': 1},
};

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

void recordAttendance(String studentId, String courseCode, String status) {
  final String key = attendanceKey(studentId, courseCode);
  final Map<String, int> summary =
      attendanceSummary[key] ?? {'present': 0, 'absent': 0, 'late': 0};
  final String field = status.toLowerCase();
  summary[field] = (summary[field] ?? 0) + 1;
  attendanceSummary[key] = summary;
}
