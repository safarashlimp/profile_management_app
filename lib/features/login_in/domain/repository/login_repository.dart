import 'package:dartz/dartz.dart';
import 'package:profile_management_app/features/login_in/domain/entities/login_entity.dart';

abstract class LoginRepository {
  Future<Either<String, LoginEntity>> login({
    required String email,
    required String password,
  });
}
