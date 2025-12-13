
import 'package:dartz/dartz.dart';
import 'package:profile_management_app/features/sign_up/domain/entities/sign_up_entitiy.dart';

abstract class SignUpRepository {
  Future<Either<String, SignUpEntity>> signup({
    required String fullname,
    required String email,
    required String password,
    required String phone
  });
}