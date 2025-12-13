import 'package:dio/dio.dart';
import 'package:profile_management_app/features/sign_up/data/model/sign_up_model.dart';

abstract class SignUpDataSource {
  Future<SignUpModel> signup(
    String fullname,
    String email,
    String password,
    String phone,
  );
}

class SignUpDataSourceImpl implements SignUpDataSource {
  final Dio dio;

  SignUpDataSourceImpl({required this.dio});

  @override
  Future<SignUpModel> signup(
    String fullname,
    String email,
    String password,
    String phone,
  ) async {
    try {
      final response = await dio.post(
        'http://192.168.1.12:3000/api/auth/register', // 🔗 your API endpoint
        data: {
          "full_name": fullname,
          'email': email,
          'password': password,
          'phone': phone,
        },
        options: Options(headers: {'Content-Type': 'application/json'}),
      );

      if (response.statusCode == 200) {
        // ✅ Convert JSON to Model
        final signUpModel = SignUpModel.fromJson(response.data);
        return signUpModel;
      } else {
        throw Exception('Failed to Sign Up: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Login API error: ${e.response?.data ?? e.message}');
    }
  }
}
