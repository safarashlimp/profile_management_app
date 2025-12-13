import 'dart:io';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'students_event.freezed.dart';


@freezed
class StudentsEvent with _$StudentsEvent {
  /// Fetch all students (optional search query)
  const factory StudentsEvent.getStudents({
    required String token,
    @Default("") String query,
  }) = GetStudents;

  /// Get a single student by ID
  const factory StudentsEvent.getStudentById({
    required int id,
    required String token,
  }) = GetStudentById;

  /// Add new student
  const factory StudentsEvent.addStudent({
    required Map<String, dynamic> data,
    File? profilePic,
    required String token,
  }) = AddStudent;

  /// Update existing student
  const factory StudentsEvent.updateStudent({
    required int id,
    required Map<String, dynamic> data,
    File? profilePic,
    required String token,
  }) = UpdateStudent;

  /// Delete student
  const factory StudentsEvent.deleteStudent({
    required int id,
    required String token,
  }) = DeleteStudent;
}
