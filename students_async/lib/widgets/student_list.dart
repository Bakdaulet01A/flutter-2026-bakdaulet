import 'package:flutter/material.dart';

import '../api/fake_api.dart';

class StudentList extends StatelessWidget {
  const StudentList({
    super.key,
    required this.students,
    required this.onReload,
    this.compact = false,
  });

  final List<Student> students;
  final VoidCallback onReload;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Students'),
        actions: [
          IconButton(
            onPressed: onReload,
            icon: const Icon(Icons.refresh),
            tooltip: 'Reload',
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];

          return ListTile(
            dense: compact,
            title: Text(student.name),
            subtitle: Text(student.group),
            trailing: Text(student.gpa?.toStringAsFixed(1) ?? '—'),
          );
        },
      ),
    );
  }
}
