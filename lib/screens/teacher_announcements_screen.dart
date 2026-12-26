import 'package:flutter/material.dart';

class TeacherAnnouncementsScreen extends StatefulWidget {
  const TeacherAnnouncementsScreen({super.key});

  @override
  State<TeacherAnnouncementsScreen> createState() =>
      _TeacherAnnouncementsScreenState();
}

class _TeacherAnnouncementsScreenState
    extends State<TeacherAnnouncementsScreen> {
  final Color maroon = const Color(0xFF780A3D);

  final TextEditingController titleController =
      TextEditingController();

  final TextEditingController messageController =
      TextEditingController();

  String selectedCourse = 'All Students';

  final List<String> courses = [
    'All Students',
    'ITCS312',
    'ITCS301',
    'ITCS305',
    'ITCS310',
  ];

  final List<Map<String, String>> announcements = [
    {
      'title': 'Welcome to the New Semester',
      'message':
          'Welcome everyone! We wish you a successful and productive semester.',
      'course': 'All Students',
      'date': 'December 20, 2026',
    },
    {
      'title': 'Mobile Application Assignment',
      'message':
          'Please complete your Flutter assignment before the deadline.',
      'course': 'ITCS312',
      'date': 'December 22, 2026',
    },
    {
      'title': 'Database Quiz',
      'message':
          'A short database quiz will be held during the next class.',
      'course': 'ITCS301',
      'date': 'December 24, 2026',
    },
  ];

  @override
  void dispose() {
    titleController.dispose();
    messageController.dispose();
    super.dispose();
  }

  void publishAnnouncement() {
    final title = titleController.text.trim();
    final message = messageController.text.trim();

    if (title.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter both title and message.'),
        ),
      );
      return;
    }

    setState(() {
      announcements.insert(0, {
        'title': title,
        'message': message,
        'course': selectedCourse,
        'date': 'December 26, 2026',
      });

      titleController.clear();
      messageController.clear();
      selectedCourse = 'All Students';
    });

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Announcement published successfully!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void deleteAnnouncement(int index) {
    setState(() {
      announcements.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Announcement deleted.'),
      ),
    );
  }

  void showAddAnnouncementDialog() {
    titleController.clear();
    messageController.clear();

    selectedCourse = 'All Students';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, updateDialog) {
            return AlertDialog(
              title: const Text(
                'New Announcement',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Announcement Title',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 15),

                    TextField(
                      controller: messageController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Announcement Message',
                        alignLabelWithHint: true,
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 15),

                    DropdownButtonFormField<String>(
                      value: selectedCourse,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Target Course',
                        border: OutlineInputBorder(),
                      ),

                      items: courses.map((course) {
                        return DropdownMenuItem<String>(
                          value: course,
                          child: Text(course),
                        );
                      }).toList(),

                      onChanged: (value) {
                        updateDialog(() {
                          selectedCourse = value!;
                        });
                      },
                    ),
                  ],
                ),
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Cancel'),
                ),

                ElevatedButton(
                  onPressed: publishAnnouncement,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: maroon,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Publish'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4F6),

      appBar: AppBar(
        title: const Text(
          'Announcements',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: maroon,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: showAddAnnouncementDialog,
        backgroundColor: maroon,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('New Announcement'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Manage Announcements',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Share important information with your students.',
              style: TextStyle(
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 20),

            // Announcement Count
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: maroon,
                borderRadius: BorderRadius.circular(15),
              ),

              child: Row(
                children: [
                  const Icon(
                    Icons.campaign,
                    color: Colors.white,
                    size: 35,
                  ),

                  const SizedBox(width: 15),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Announcements',
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        '${announcements.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Published Announcements',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Announcement List
            Expanded(
              child: announcements.isEmpty
                  ? const Center(
                      child: Text(
                        'No announcements available.',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: announcements.length,

                      itemBuilder: (context, index) {
                        final announcement =
                            announcements[index];

                        return Card(
                          color: Colors.white,
                          elevation: 2,
                          margin: const EdgeInsets.only(
                            bottom: 14,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),

                          child: Padding(
                            padding: const EdgeInsets.all(16),

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor:
                                          const Color(0xFFF7EAF0),
                                      child: Icon(
                                        Icons.campaign,
                                        color: maroon,
                                      ),
                                    ),

                                    const SizedBox(width: 10),

                                    Expanded(
                                      child: Text(
                                        announcement['title']!,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),

                                    IconButton(
                                      onPressed: () {
                                        deleteAnnouncement(index);
                                      },
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        color: Colors.red,
                                      ),
                                      tooltip: 'Delete',
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 12),

                                Text(
                                  announcement['message']!,
                                  style: const TextStyle(
                                    color: Colors.black87,
                                    height: 1.5,
                                  ),
                                ),

                                const SizedBox(height: 15),

                                Row(
                                  children: [
                                    const Icon(
                                      Icons.book,
                                      size: 16,
                                      color: Colors.grey,
                                    ),

                                    const SizedBox(width: 5),

                                    Text(
                                      announcement['course']!,
                                      style: TextStyle(
                                        color: maroon,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),

                                    const Spacer(),

                                    const Icon(
                                      Icons.calendar_today,
                                      size: 14,
                                      color: Colors.grey,
                                    ),

                                    const SizedBox(width: 5),

                                    Text(
                                      announcement['date']!,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 11,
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
}