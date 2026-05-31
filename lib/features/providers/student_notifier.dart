// ignore: depend_on_referenced_packages
import 'package:profile_management/features/students/domain/student_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'student_notifier.g.dart';
@riverpod
class StudentNotifier extends _$StudentNotifier{
@override
List<StudentModel> build(){
  return [];
}
void addStudent(StudentModel student){
  state = [...state, student];
}
void updateStudent(StudentModel updatedStudent){
  state = state.map((student){
    return student.id == updatedStudent.id ? updatedStudent : student;
  }).toList();
}
void deleteStudent(String id){
  state = state.where((student)=> student.id != id).toList();
}
void toggleStatus(String id){
  state = state.map((student){
    if (student.id == id){
      return student.copyWith(
        isActive: !student.isActive,
      );
      
    }
    return student;
  }).toList();
}
}