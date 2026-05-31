import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profile_management/features/providers/student_notifier.dart';
import 'package:profile_management/features/students/domain/student_model.dart';

class StudentFormDialog extends ConsumerStatefulWidget {
  final StudentModel? student;
  const StudentFormDialog({super.key, required this.student});
@override
ConsumerState<StudentFormDialog>createState()=> _StudentFormDialogState();
}
class  _StudentFormDialogState extends ConsumerState<StudentFormDialog>{
  final formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController emailAddressController;
  late TextEditingController courseController;
  late TextEditingController levelController;

  @override
  void initState(){
    super.initState();
    nameController = TextEditingController(
      text: widget.student?.fullName ?? '',
    );
    emailAddressController = TextEditingController(
      text: widget.student?.emailAddress ?? '',
    );
    courseController = TextEditingController(
      text: widget.student?.course ?? '',
    );
    levelController = TextEditingController(
      text: widget.student?.level ?? '',
    );
  }
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.student == null ?
        'Add Student' : 'Edit Student',
      ),
      content: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full name'
                ),
                validator: (value){
                  if (value == null || value.isEmpty){
                    return 'Enter full name';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: emailAddressController,
                decoration: const InputDecoration(labelText: 'Email',
                ),
              ),
              TextFormField(
                controller: courseController,
                decoration: const InputDecoration(labelText: 'Course',
                ),
              ),
              TextFormField(
                controller: levelController,
                decoration: const InputDecoration(labelText: 'Level',
                ),
              ),
            ],
          ),
        ),
        ),
        actions: [
          ElevatedButton(
            onPressed: (){
            if (formKey.currentState!.validate()){
              final student = StudentModel (
                id: widget.student?.id ?? 
                Random().nextInt(99999).toString(),
              fullName: nameController.text,
              emailAddress: emailAddressController.text,
              course: courseController.text,
              level: levelController.text,
              isActive: widget.student?.isActive?? true, 
              );
              final notifier = ref.read(studentProvider.notifier);
              if (widget.student == null) {
                notifier.addStudent(student);
              } else {
                notifier.updateStudent(student);
              }
              Navigator.pop(context);
              }
          },
              child: Text(widget.student == null ? 'Add' : 'Update',
              ),
          ),
        ],
    );        
            }
          }