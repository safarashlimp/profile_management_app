import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:profile_management_app/features/list_all_student_profile/domain/entities/students_entity.dart';


abstract class StudentsRepository {
  Future<Either<String, List<StudentsEntity>>> getStudents(
    String token, {
    String query = "",
  });

  Future<Either<String, StudentsEntity>> getStudentById(
    int id,
    String token,
  );

  Future<Either<String, StudentsEntity>> addStudent(
    Map<String, dynamic> data,
    File? profilePic,
    String token,
  );

  Future<Either<String, StudentsEntity>> updateStudent(
    int id,
    Map<String, dynamic> data,
    File? profilePic,
    String token,
  );

  Future<Either<String, bool>> deleteStudent(
    int id,
    String token,
  );
}
