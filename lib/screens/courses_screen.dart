// lib/screens/courses_screen.dart
import 'package:flutter/material.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  final List<Map<String, String>> courses = const [
    {'title': 'Mathematics 101', 'instructor': 'Prof. Smith'},
    {'title': 'Physics Lab', 'instructor': 'Dr. Jane'},
    {'title': 'English Literature', 'instructor': 'Ms. Brown'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 16),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue[100],
              child: Icon(
                _getIconForCourse(course['title']!),
                color: Colors.blue[800],
              ),
            ),
            title: Text(
              course['title']!,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(course['instructor']!),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Navigate to course details if needed
            },
          ),
        );
      },
    );
  }

  IconData _getIconForCourse(String title) {
    if (title.contains('Math')) return Icons.calculate;
    if (title.contains('Physics')) return Icons.science;
    if (title.contains('English')) return Icons.book;
    return Icons.school;
  }
}
