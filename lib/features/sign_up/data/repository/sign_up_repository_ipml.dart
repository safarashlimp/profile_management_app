import 'package:dartz/dartz.dart';
import 'package:profile_management_app/features/sign_up/data/data_source/sign_up_data_source.dart';
import 'package:profile_management_app/features/sign_up/domain/entities/sign_up_entitiy.dart';
import 'package:profile_management_app/features/sign_up/domain/repository/sign_up_repository.dart';

class SignUpRepositoryImpl implements SignUpRepository {
  final SignUpDataSource signUpDataSource;

  SignUpRepositoryImpl({required this.signUpDataSource});

  @override
  Future<Either<String, SignUpEntity>> signup({
    required String fullname,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      final model = await signUpDataSource.signup(
        fullname,
        email,
        password,
        phone,
      );
      return Right(SignUpEntity.fromModel(model));
    } catch (e) {
      return Left(e.toString());
    }
  }
}
