import 'dart:io';
import 'package:dio/dio.dart';
import 'package:profile_management_app/features/list_all_student_profile/data/model/students_model.dart';

abstract class StudentsDataSource {
  Future<List<StudentsModel>> getStudents(String token, {String query = ""});
  Future<StudentsModel> getStudentById(int id, String token);
  Future<StudentsModel> addStudent(
    Map<String, dynamic> data,
    File? profilePic,
    String token,
  );
  Future<StudentsModel> updateStudent(
    int id,
    Map<String, dynamic> data,
    File? profilePic,
    String token,
  );
  Future<bool> deleteStudent(int id, String token);
}

class StudentsDataSourceImpl implements StudentsDataSource {
  final Dio dio;
  final String baseUrl = "http://localhost:3000/api/students";

  StudentsDataSourceImpl({required this.dio});

  // -----------------------------
  //  GET ALL + SEARCH COMBINED
  // -----------------------------
  @override
  Future<List<StudentsModel>> getStudents(
    String token, {
    String query = "",
  }) async {
    try {
      final response = await dio.get(
        baseUrl,
        queryParameters: query.isNotEmpty ? {"query": query} : null,
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      final data = response.data['data'] as List;
      return data.map((e) => StudentsModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception('Students API error: ${e.response?.data ?? e.message}');
    }
  }

  // -----------------------------
  //  GET STUDENT BY ID
  // -----------------------------
  @override
  Future<StudentsModel> getStudentById(int id, String token) async {
    try {
      final response = await dio.get(
        "$baseUrl/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      return StudentsModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw Exception(
        'Get Student API error: ${e.response?.data ?? e.message}',
      );
    }
  }

  // -----------------------------
  //  ADD STUDENT
  // -----------------------------
  @override
  Future<StudentsModel> addStudent(
    Map<String, dynamic> data,
    File? profilePic,
    String token,
  ) async {
    try {
      final formData = FormData.fromMap({
        ...data,
        if (profilePic != null)
          "profile_pic": await MultipartFile.fromFile(
            profilePic.path,
            filename: profilePic.path.split("/").last,
          ),
      });

      final response = await dio.post(
        baseUrl,
        data: formData,
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Content-Type": "multipart/form-data",
          },
        ),
      );

      return StudentsModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw Exception(
        'Add Student API error: ${e.response?.data ?? e.message}',
      );
    }
  }

  // -----------------------------
  //  UPDATE STUDENT
  // -----------------------------
  @override
  Future<StudentsModel> updateStudent(
    int id,
    Map<String, dynamic> data,
    File? profilePic,
    String token,
  ) async {
    try {
      final formData = FormData.fromMap({
        ...data,
        if (profilePic != null)
          "profile_pic": await MultipartFile.fromFile(
            profilePic.path,
            filename: profilePic.path.split("/").last,
          ),
      });

      final response = await dio.put(
        "$baseUrl/$id",
        data: formData,
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Content-Type": "multipart/form-data",
          },
        ),
      );

      return StudentsModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw Exception(
        'Update Student API error: ${e.response?.data ?? e.message}',
      );
    }
  }

  // -----------------------------
  //  DELETE STUDENT
  // -----------------------------
  @override
  Future<bool> deleteStudent(int id, String token) async {
    try {
      final response = await dio.delete(
        "$baseUrl/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      return response.statusCode == 200;
    } on DioException catch (e) {
      throw Exception(
        'Delete Student API error: ${e.response?.data ?? e.message}',
      );
    }
  }
}
