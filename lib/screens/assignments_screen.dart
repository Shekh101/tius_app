import 'package:flutter/material.dart';
import '../data/sample_assignments.dart';

class AssignmentsScreen extends StatefulWidget {
  const AssignmentsScreen({super.key});

  @override
  State<AssignmentsScreen> createState() =>
      _AssignmentsScreenState();
}

class _AssignmentsScreenState extends State<AssignmentsScreen> {
  final Color maroon = const Color(0xFF780A3D);

  String selectedFilter = 'All';

  List<Map<String, dynamic>> get assignments => assignmentList;

  List<Map<String, dynamic>> get filteredAssignments {
    if (selectedFilter == 'All') {
      return assignments;
    }

    return assignments
        .where((assignment) =>
            assignment['status'] == selectedFilter)
        .toList();
  }

  void submitAssignment(int index) {
    final assignment = filteredAssignments[index];

    setState(() {
      assignment['status'] = 'Submitted';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Assignment marked as submitted.'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Color getStatusColor(String status) {
    if (status == 'Pending') {
      return Colors.orange;
    } else if (status == 'Submitted') {
      return Colors.blue;
    }

    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = filteredAssignments;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4F6),

      appBar: AppBar(
        title: const Text(
          'My Assignments',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: maroon,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Assignments Overview',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Track your assignments and deadlines.',
              style: TextStyle(
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 20),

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
                    Icons.assignment,
                    color: Colors.white,
                    size: 35,
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Assignments',
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${assignments.length}',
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

            const SizedBox(height: 20),

            Wrap(
              spacing: 8,
              children: [
                _buildFilter('All'),
                _buildFilter('Pending'),
                _buildFilter('Submitted'),
                _buildFilter('Graded'),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              'Assignment List',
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
                        'No assignments found.',
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final assignment = filtered[index];

                        final status = assignment['status'];
                        final color = getStatusColor(status);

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
                                        Icons.assignment,
                                        color: maroon,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        assignment['title'],
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 14),

                                Text(
                                  assignment['course'],
                                  style: const TextStyle(
                                    color: Colors.black87,
                                  ),
                                ),

                                const SizedBox(height: 6),

                                Text(
                                  'Course Code: ${assignment['code']}',
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),

                                const SizedBox(height: 12),

                                Row(
                                  children: [
                                    const Icon(
                                      Icons.calendar_today,
                                      size: 16,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        'Deadline: ${assignment['deadline']}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 12),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 7,
                                      ),
                                      decoration: BoxDecoration(
                                        color: color.withValues(
                                          alpha: 0.12,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        status,
                                        style: TextStyle(
                                          color: color,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),

                                    if (status == 'Graded')
                                      Text(
                                        'Mark: ${assignment['mark']}',
                                        style: TextStyle(
                                          color: maroon,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                  ],
                                ),

                                if (status == 'Pending') ...[
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        submitAssignment(index);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: maroon,
                                        foregroundColor: Colors.white,
                                      ),
                                      child: const Text(
                                        'Mark as Submitted',
                                      ),
                                    ),
                                  ),
                                ],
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

  Widget _buildFilter(String filter) {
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