import 'package:flutter/material.dart';
import '../data/sample_courses.dart';
import '../models/course.dart';
import '../theme/app_theme.dart';
import '../widgets/course_card.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final TextEditingController searchController = TextEditingController();
  String searchText = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<Course> get filteredCourses {
    final String query = searchText.toLowerCase();
    return sampleCourses.where((course) {
      return course.courseName.toLowerCase().contains(query) ||
          course.courseCode.toLowerCase().contains(query) ||
          course.instructor.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final List<Course> courses = filteredCourses;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Courses',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'My Enrolled Courses',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.maroon,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'You have ${sampleCourses.length} courses this semester.',
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: searchController,
                  onChanged: (value) {
                    setState(() {
                      searchText = value.trim();
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search by name, code or instructor',
                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppTheme.maroon,
                    ),
                    suffixIcon: searchText.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              searchController.clear();
                              setState(() {
                                searchText = '';
                              });
                            },
                          ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: courses.isEmpty
                ? const Center(
                    child: Text(
                      'No courses match your search.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                    itemCount: courses.length,
                    itemBuilder: (context, index) {
                      return CourseCard(course: courses[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
