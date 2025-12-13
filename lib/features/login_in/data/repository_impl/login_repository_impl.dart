import 'package:dartz/dartz.dart';
import 'package:profile_management_app/features/login_in/data/data_source/login_data_source.dart';
import 'package:profile_management_app/features/login_in/domain/entities/login_entity.dart';
import 'package:profile_management_app/features/login_in/domain/repository/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteDataSource remoteDataSource;

  LoginRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<String, LoginEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final model = await remoteDataSource.login(email,password);
      return Right(LoginEntity.fromModel(model));
    } catch (e) {
      return Left(e.toString());
    }
  }
}
  