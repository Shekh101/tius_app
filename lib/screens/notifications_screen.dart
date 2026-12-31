import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final Color maroon = const Color(0xFF780A3D);

  String selectedFilter = 'All';

  final List<Map<String, dynamic>> notifications = [
    {
      'title': 'New Grade Published',
      'message': 'Your Mobile Application Development assignment grade is now available.',
      'category': 'Grades',
      'date': 'Today',
      'icon': Icons.grade,
      'isRead': false,
    },
    {
      'title': 'Upcoming Examination',
      'message': 'Your Database Systems examination is scheduled for next week.',
      'category': 'Exams',
      'date': 'Yesterday',
      'icon': Icons.event,
      'isRead': false,
    },
    {
      'title': 'Attendance Warning',
      'message': 'Your attendance in Computer Networks needs attention.',
      'category': 'Attendance',
      'date': '2 days ago',
      'icon': Icons.fact_check,
      'isRead': true,
    },
    {
      'title': 'New Course Material',
      'message': 'Your teacher has shared new learning materials for Web Development.',
      'category': 'Courses',
      'date': '3 days ago',
      'icon': Icons.menu_book,
      'isRead': true,
    },
    {
      'title': 'University Announcement',
      'message': 'Please check the latest university announcements for important information.',
      'category': 'Announcements',
      'date': '4 days ago',
      'icon': Icons.campaign,
      'isRead': false,
    },
  ];

  List<Map<String, dynamic>> get filteredNotifications {
    if (selectedFilter == 'Unread') {
      return notifications
          .where((notification) => !notification['isRead'])
          .toList();
    }

    return notifications;
  }

  int get unreadCount {
    return notifications
        .where((notification) => !notification['isRead'])
        .length;
  }

  void markAsRead(int index) {
    final notification = filteredNotifications[index];

    setState(() {
      notification['isRead'] = true;
    });
  }

  void markAllAsRead() {
    setState(() {
      for (final notification in notifications) {
        notification['isRead'] = true;
      }
    });
  }

  void openNotification(Map<String, dynamic> notification) {
    setState(() {
      notification['isRead'] = true;
    });

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(notification['title']),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(notification['message']),
              const SizedBox(height: 15),
              Text(
                '${notification['category']} • ${notification['date']}',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = filteredNotifications;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4F6),

      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: maroon,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: unreadCount == 0 ? null : markAllAsRead,
            icon: const Icon(Icons.done_all),
            tooltip: 'Mark all as read',
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                    Icons.notifications_active,
                    color: Colors.white,
                    size: 35,
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Unread Notifications',
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        unreadCount.toString(),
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

            Row(
              children: [
                _buildFilterButton('All'),
                const SizedBox(width: 10),
                _buildFilterButton('Unread'),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              'Recent Notifications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: filtered.isEmpty
                  ? const Center(
                      child: Text(
                        'No notifications available.',
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final notification = filtered[index];

                        return Card(
                          color: Colors.white,
                          elevation: 2,
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(14),

                            leading: CircleAvatar(
                              backgroundColor: const Color(0xFFF7EAF0),
                              child: Icon(
                                notification['icon'],
                                color: maroon,
                              ),
                            ),

                            title: Text(
                              notification['title'],
                              style: TextStyle(
                                fontWeight:
                                    notification['isRead']
                                        ? FontWeight.normal
                                        : FontWeight.bold,
                              ),
                            ),

                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    notification['message'],
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 7),
                                  Text(
                                    notification['date'],
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            trailing: notification['isRead']
                                ? const Icon(
                                    Icons.check_circle_outline,
                                    color: Colors.grey,
                                  )
                                : Container(
                                    width: 9,
                                    height: 9,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF780A3D),
                                      shape: BoxShape.circle,
                                    ),
                                  ),

                            onTap: () {
                              openNotification(notification);
                            },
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

  Widget _buildFilterButton(String filter) {
    final isSelected = selectedFilter == filter;

    return ChoiceChip(
      label: Text(filter),
      selected: isSelected,
      selectedColor: maroon,
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : maroon,
        fontWeight: FontWeight.bold,
      ),
      onSelected: (selected) {
        setState(() {
          selectedFilter = filter;
        });
      },
    );
  }
}