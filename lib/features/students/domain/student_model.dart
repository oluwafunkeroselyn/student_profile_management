class StudentModel{
  final String id;
  final String fullName;
  final String emailAddress;
  final String course;
  final String level;
  final bool isActive;

const StudentModel({
  required this.id,
  required this.fullName,
  required this.emailAddress,
  required this.course,
  required this.level,
  required this.isActive
});
StudentModel copyWith({
  String? id,
  String? fullName,
  String? emailAddress,
  String? course,
  String? level,
  bool? isActive,
}){
  return StudentModel(id: id?? this.id, 
  fullName: fullName?? this.fullName, 
  emailAddress: emailAddress?? this.emailAddress, 
  course: course??this.course, 
  level: level??this.level, 
  isActive: isActive??this.isActive,
  );
}
}