import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:profile_management_app/features/list_all_student_profile/data/data_sources/students_data_sources.dart';

import 'package:profile_management_app/features/list_all_student_profile/data/model/students_model.dart';
import 'package:profile_management_app/features/list_all_student_profile/domain/entities/students_entity.dart';
import 'package:profile_management_app/features/list_all_student_profile/domain/repository/students_repository.dart';

class StudentsRepositoryImpl implements StudentsRepository {
  final StudentsDataSource dataSource;

  StudentsRepositoryImpl({required this.dataSource});

  // ---------------------------------------------------------
  // GET ALL STUDENTS + SEARCH
  // ---------------------------------------------------------
  @override
  Future<Either<String, List<StudentsEntity>>> getStudents(
    String token, {
    String query = "",
  }) async {
    try {
      final List<StudentsModel> models =
          await dataSource.getStudents(token, query: query);

      final entities =
          models.map((model) => StudentsEntity.fromModel(model)).toList();

      return Right(entities);
    } catch (e) {
      return Left(e.toString());
    }
  }

  // ---------------------------------------------------------
  // GET STUDENT BY ID
  // ---------------------------------------------------------
  @override
  Future<Either<String, StudentsEntity>> getStudentById(
    int id,
    String token,
  ) async {
    try {
      final StudentsModel model = await dataSource.getStudentById(id, token);
      return Right(StudentsEntity.fromModel(model));
    } catch (e) {
      return Left(e.toString());
    }
  }

  // ---------------------------------------------------------
  // ADD STUDENT
  // ---------------------------------------------------------
  @override
  Future<Either<String, StudentsEntity>> addStudent(
    Map<String, dynamic> data,
    File? profilePic,
    String token,
  ) async {
    try {
      final StudentsModel model =
          await dataSource.addStudent(data, profilePic, token);

      return Right(StudentsEntity.fromModel(model));
    } catch (e) {
      return Left(e.toString());
    }
  }

  // ---------------------------------------------------------
  // UPDATE STUDENT
  // ---------------------------------------------------------
  @override
  Future<Either<String, StudentsEntity>> updateStudent(
    int id,
    Map<String, dynamic> data,
    File? profilePic,
    String token,
  ) async {
    try {
      final StudentsModel model = await dataSource.updateStudent(
        id,
        data,
        profilePic,
        token,
      );

      return Right(StudentsEntity.fromModel(model));
    } catch (e) {
      return Left(e.toString());
    }
  }

  // ---------------------------------------------------------
  // DELETE STUDENT
  // ---------------------------------------------------------
  @override
  Future<Either<String, bool>> deleteStudent(
    int id,
    String token,
  ) async {
    try {
      final bool result = await dataSource.deleteStudent(id, token);
      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
