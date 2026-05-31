import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:profile_management/features/providers/search%20bar/search_provider.dart';

import 'package:profile_management/features/students/presentations/widgets/empty_state.dart';
import 'package:profile_management/features/students/presentations/widgets/student_card.dart';
import 'package:profile_management/features/students/presentations/widgets/student_form_dialog.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final students = ref.watch(filteredStudentsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Profiles'),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => const StudentFormDialog(
              student: null,
            ),
          );
        },
        child: const Icon(Icons.add),
      ),

      body: students.isEmpty
          ? const EmptyState()
          : ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];

                return StudentCard(student: student);
              },
            ),
    );
  }
}