import 'package:profile_management/features/providers/student_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:profile_management/features/students/domain/student_model.dart';
part 'search_provider.g.dart';

@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() {
    return '';
  }

  void updateQuery(String value) {
    state = value;
  }
}

@riverpod
List<StudentModel> filteredStudents(Ref ref) {
  final query = ref.watch(searchQueryProvider).toLowerCase();
  final students = ref.watch(studentProvider);

  if (query.isEmpty)    return students;
  

  return students.where((student) {
    return student.fullName
        .toLowerCase()
        .contains(query);
  }).toList();
}