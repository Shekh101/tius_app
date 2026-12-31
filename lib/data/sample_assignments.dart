final List<Map<String, dynamic>> assignmentList = [
  {
    'title': 'Flutter UI Design',
    'course': 'Mobile Application Development',
    'code': 'ITCS312',
    'deadline': 'January 5, 2027',
    'status': 'Pending',
    'mark': '-',
  },
  {
    'title': 'Database ER Diagram',
    'course': 'Database Systems',
    'code': 'ITCS301',
    'deadline': 'January 8, 2027',
    'status': 'Submitted',
    'mark': '-',
  },
  {
    'title': 'HTML and CSS Project',
    'course': 'Web Development',
    'code': 'ITCS305',
    'deadline': 'December 25, 2026',
    'status': 'Graded',
    'mark': '18/20',
  },
  {
    'title': 'Software Requirements',
    'course': 'Software Engineering',
    'code': 'ITCS310',
    'deadline': 'January 12, 2027',
    'status': 'Pending',
    'mark': '-',
  },
  {
    'title': 'Network Configuration',
    'course': 'Computer Networks',
    'code': 'ITCS315',
    'deadline': 'December 28, 2026',
    'status': 'Graded',
    'mark': '16/20',
  },
];

int pendingAssignmentsCount() {
  int count = 0;
  for (final assignment in assignmentList) {
    if (assignment['status'] == 'Pending') {
      count++;
    }
  }
  return count;
}

int assignmentsForCourses(List<String> courseCodes) {
  int count = 0;
  for (final assignment in assignmentList) {
    if (courseCodes.contains(assignment['code'])) {
      count++;
    }
  }
  return count;
}
