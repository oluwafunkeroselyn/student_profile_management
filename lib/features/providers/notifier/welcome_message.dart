import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'welcome_message.g.dart';

@riverpod
String welcomeMessage(Ref ref) {
  return "Welcome to the Student Profile Management System";
}