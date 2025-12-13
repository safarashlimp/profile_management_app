
// import 'package:dio/dio.dart';
// import 'package:profile_management_app/features/login_in/data/models/login_model.dart';

// abstract class LoginRemoteDataSource {
//   Future<LoginModel> login(String email, String password);
// }

// class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
//   final Dio dio;

//   LoginRemoteDataSourceImpl({required this.dio});

//   @override
//   Future<LoginModel> login(
//     String email,
//     String password,
//   ) async {
//     try {
//       final response = await dio.post(
//         'http://192.168.1.4:3000/api/auth/login', // 🔗 your API endpoint
//         data: {
//           'email' : email,
//           'password': password,
//         },      
//         options: Options(headers: {'Content-Type': 'application/json'}),
        
//       );

//       if (response.statusCode == 200) {
//         // ✅ Convert JSON to Model
//         final loginModel = LoginModel.fromJson(response.data);
//         return loginModel;
//       } else {
//         throw Exception('Failed to login: ${response.statusCode}');
//       }
//     } on DioException catch (e) {
//       throw Exception('Login API error: ${e.response?.data ?? e.message}');
//     }
//   }
// }

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:profile_management_app/features/login_in/data/models/login_model.dart';

abstract class LoginRemoteDataSource {
  Future<LoginModel> login(String email, String password);
}

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  final Dio dio;

  LoginRemoteDataSourceImpl({required this.dio});

  @override
  Future<LoginModel> login(
    String email,
    String password,
  ) async {
    try {
      final response = await dio.post(
        'http://192.168.1.12:3000/api/auth/login',
        data: {
          'email': email,
          'password': password,
        },
        options: Options(headers: {
          'Content-Type': 'application/json',
        }),
      );

      if (response.statusCode == 200) {
        // Convert JSON to model
        final loginModel = LoginModel.fromJson(response.data);

        // -------------------------------------------------------
        // ✅ CORRECT → token is inside loginModel.data.token
        // -------------------------------------------------------
        final token = loginModel.data.token;

        // Save token
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", token);

        print("TOKEN SAVED: $token");

        return loginModel;
      } else {
        throw Exception('Failed to login: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Login API error: ${e.response?.data ?? e.message}');
    }
  }
}
