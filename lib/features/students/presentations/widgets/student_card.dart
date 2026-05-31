import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profile_management/features/providers/student_notifier.dart';
import 'package:profile_management/features/students/domain/student_model.dart';
import 'package:profile_management/features/students/presentations/widgets/student_form_dialog.dart';

class StudentCard extends ConsumerWidget {
  final StudentModel student;
  const StudentCard({required this.student, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        title: Text(student.fullName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(student.emailAddress),
            Text(student.course),
            Text(student.level),
            Text(student.isActive ? "Active" : "Inactive",
            ),
          ],
        ),
        trailing: PopupMenuButton(itemBuilder: (context)=>[
          const PopupMenuItem(
            value: 'edit',
            child: Text('Edit'),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Text('Delete'),
              ),
              const PopupMenuItem(
              value: 'toggle',
              child: Text('Toggle Status'),
              ), 
        ],
        onSelected: (value){
          final notifier = ref.read(studentProvider.notifier);
          if(value == 'delete'){
            notifier.deleteStudent(student.id);
          }

          if (value == 'toggle'){
            notifier.toggleStatus(student.id);
          } 
          if (value == 'edit'){
            showDialog(context: context, 
            builder: (_)=> StudentFormDialog(
              student: student,
            ),
            );
          }
        },
        ),
      ),
    );
  }
}