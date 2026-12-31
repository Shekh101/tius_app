import 'package:flutter/material.dart';
import '../data/sample_announcements.dart';
import '../models/announcement.dart';
import '../theme/app_theme.dart';

class AnnouncementsScreen extends StatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  String selectedCategory = 'All';

  final List<String> categories = [
    'All',
    'General',
    'Exams',
    'Registration',
    'Events',
    'Course',
  ];

  List<Announcement> get filteredAnnouncements {
    if (selectedCategory == 'All') {
      return announcementList;
    }
    return announcementList
        .where((announcement) => announcement.category == selectedCategory)
        .toList();
  }

  IconData iconForCategory(String category) {
    if (category == 'Exams') return Icons.event_note;
    if (category == 'Registration') return Icons.app_registration;
    if (category == 'Events') return Icons.computer;
    if (category == 'Course') return Icons.school;
    return Icons.campaign;
  }

  Color colorForCategory(String category) {
    if (category == 'Exams') return Colors.red;
    if (category == 'Registration') return Colors.orange;
    if (category == 'Events') return Colors.green;
    if (category == 'Course') return AppTheme.maroon;
    return Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    final List<Announcement> announcements = filteredAnnouncements;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Announcements',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppTheme.maroon,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Row(
              children: [
                for (final category in categories)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: selectedCategory == category,
                      selectedColor: AppTheme.maroon,
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: selectedCategory == category
                            ? Colors.white
                            : AppTheme.maroon,
                        fontWeight: FontWeight.bold,
                      ),
                      onSelected: (selected) {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: announcements.isEmpty
                ? const Center(
                    child: Text(
                      'No announcements in this category.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: announcements.length,
                    itemBuilder: (context, index) {
                      return _buildAnnouncementCard(announcements[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementCard(Announcement announcement) {
    final Color color = colorForCategory(announcement.category);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: color.withValues(alpha: 0.12),
                  child: Icon(
                    iconForCategory(announcement.category),
                    color: color,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    announcement.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFCEAF1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    announcement.category,
                    style: const TextStyle(
                      color: AppTheme.maroon,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  announcement.date,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              announcement.message,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.person_outline,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    '${announcement.author} • ${announcement.course}',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
