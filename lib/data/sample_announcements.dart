import '../models/announcement.dart';

const String universityAuthor = 'TIU Administration';

final List<Announcement> announcementList = [
  const Announcement(
    title: 'Final Exam Schedule',
    message:
        'The final examination schedule has been published. Students are advised to check their exam dates and times.',
    category: 'Exams',
    course: 'All Students',
    date: 'December 25, 2026',
    author: universityAuthor,
  ),
  const Announcement(
    title: 'Database Quiz',
    message: 'A short database quiz will be held during the next class.',
    category: 'Course',
    course: 'ITCS301',
    date: 'December 24, 2026',
    author: 'Dr. Mohammed',
  ),
  const Announcement(
    title: 'University Holiday',
    message:
        'The university will be closed on the announced holiday. Regular classes will resume afterward.',
    category: 'General',
    course: 'All Students',
    date: 'December 23, 2026',
    author: universityAuthor,
  ),
  const Announcement(
    title: 'Mobile Application Assignment',
    message: 'Please complete your Flutter assignment before the deadline.',
    category: 'Course',
    course: 'ITCS312',
    date: 'December 22, 2026',
    author: 'Dr. Mohammed',
  ),
  const Announcement(
    title: 'Welcome to the New Semester',
    message:
        'Welcome everyone! We wish you a successful and productive semester.',
    category: 'Course',
    course: 'All Students',
    date: 'December 20, 2026',
    author: 'Dr. Mohammed',
  ),
  const Announcement(
    title: 'Registration Reminder',
    message:
        'Students are reminded to complete their course registration before the deadline.',
    category: 'Registration',
    course: 'All Students',
    date: 'December 20, 2026',
    author: universityAuthor,
  ),
  const Announcement(
    title: 'Programming Workshop',
    message:
        'A programming workshop will be organized for students interested in mobile application development.',
    category: 'Events',
    course: 'All Students',
    date: 'December 18, 2026',
    author: universityAuthor,
  ),
  const Announcement(
    title: 'Library Working Hours',
    message:
        'The university library has updated its working hours during the examination period.',
    category: 'General',
    course: 'All Students',
    date: 'December 15, 2026',
    author: universityAuthor,
  ),
];

List<Announcement> announcementsByAuthor(String author) {
  return announcementList
      .where((announcement) => announcement.author == author)
      .toList();
}
