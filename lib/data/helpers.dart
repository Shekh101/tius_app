import '../models/course.dart';

const List<String> weekDays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

const List<String> monthNames = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

String formatDate(DateTime date) {
  return '${monthNames[date.month - 1]} ${date.day}, ${date.year}';
}

int daysFromToday(DateTime date) {
  final DateTime now = DateTime.now();
  final DateTime today = DateTime(now.year, now.month, now.day);
  final DateTime target = DateTime(date.year, date.month, date.day);
  return target.difference(today).inDays;
}

String classDay(Course course) {
  return course.schedule.split(' - ').first;
}

String classTime(Course course) {
  return course.schedule.split(' - ').skip(1).join(' - ');
}

int daysUntilClass(Course course) {
  final int today = DateTime.now().weekday - 1;
  final int classIndex = weekDays.indexOf(classDay(course));
  if (classIndex == -1) {
    return 7;
  }
  return (classIndex - today + 7) % 7;
}

String classDayLabel(Course course) {
  final int days = daysUntilClass(course);
  if (days == 0) return 'Today';
  if (days == 1) return 'Tomorrow';
  return classDay(course);
}

List<Course> sortByNextClass(List<Course> courses) {
  final List<Course> sorted = List<Course>.from(courses);
  sorted.sort((a, b) => daysUntilClass(a).compareTo(daysUntilClass(b)));
  return sorted;
}
