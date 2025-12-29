import 'dart:io';
import 'package:dio/dio.dart';
import 'package:profile_management_app/features/my_profile/data/models/profile_model.dart';

abstract class ProfileDataSource {
  Future<ProfileModel> getProfile(String token);
  Future<ProfileModel> addProfile(
      Map<String, dynamic> data, File? photo, String token);
  Future<ProfileModel> updateProfile(
      int id, Map<String, dynamic> data, File? photo, String token);
}

class ProfileDataSourceImpl implements ProfileDataSource {
  final Dio dio;

  ProfileDataSourceImpl({required this.dio});

  @override
  Future<ProfileModel> getProfile(String token) async {
    try {
        print("TOKEN LENGTH : ${token.length}");
      print("TOKEN VALUE  : $token");

      final response = await dio.get(
        'http://192.168.1.4:3000/api/profile/me',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token', // ✅ CORRECT
          },
        ),
      );

      // Ensure nullable fields are normalized before mapping to model
      final Map<String, dynamic> responseData = Map<String, dynamic>.from(response.data);
      if (responseData.containsKey('data') && responseData['data'] is Map) {
        final Map<String, dynamic> data = Map<String, dynamic>.from(responseData['data']);
        data['date_of_birth'] = data['date_of_birth'] ?? '';
        data['profile_pic'] = data['profile_pic'] ?? '';
        responseData['data'] = data;
      }

      return ProfileModel.fromJson(responseData);
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }

  @override
  Future<ProfileModel> addProfile(
      Map<String, dynamic> data, File? photo, String token) async {
    try {
      final formData = FormData.fromMap({
        ...data,
        if (photo != null)
          'photo': await MultipartFile.fromFile(
            photo.path,
            filename: photo.path.split('/').last,
          ),
      });

      final response = await dio.post(
        'http://192.168.1.4:3000/api/profile/add',
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token', // ✅ FIXED
          },
        ),
      );

      final Map<String, dynamic> responseData = Map<String, dynamic>.from(response.data);
      if (responseData.containsKey('data') && responseData['data'] is Map) {
        final Map<String, dynamic> data = Map<String, dynamic>.from(responseData['data']);
        data['date_of_birth'] = data['date_of_birth'] ?? '';
        data['profile_pic'] = data['profile_pic'] ?? '';
        responseData['data'] = data;
      }

      return ProfileModel.fromJson(responseData);
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }

  @override
  Future<ProfileModel> updateProfile(
      int id, Map<String, dynamic> data, File? photo, String token) async {
    try {
      final formData = FormData.fromMap({
        ...data,
        if (photo != null)
          'photo': await MultipartFile.fromFile(
            photo.path,
            filename: photo.path.split('/').last,
          ),
      });

      final response = await dio.put(
        'http://192.168.1.4:3000/api/profile/update/$id',
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token', // ✅ CORRECT
          },
        ),
      );

      final Map<String, dynamic> responseData = Map<String, dynamic>.from(response.data);
      if (responseData.containsKey('data') && responseData['data'] is Map) {
        final Map<String, dynamic> data = Map<String, dynamic>.from(responseData['data']);
        data['date_of_birth'] = data['date_of_birth'] ?? '';
        data['profile_pic'] = data['profile_pic'] ?? '';
        responseData['data'] = data;
      }

      return ProfileModel.fromJson(responseData);
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }
}
