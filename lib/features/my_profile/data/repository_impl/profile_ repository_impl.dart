import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:profile_management_app/features/my_profile/data/data_sources/profile_data_sources.dart';
import 'package:profile_management_app/features/my_profile/data/models/profile_model.dart';
import 'package:profile_management_app/features/my_profile/domain/entities/profile_entity.dart';
import 'package:profile_management_app/features/my_profile/domain/repository/profile_repository.dart';


class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileDataSource dataSource;

  ProfileRepositoryImpl({required this.dataSource});

  @override
  Future<Either<String, ProfileEntity>> getProfile(String token) async {
    try {
      final ProfileModel model = await dataSource.getProfile(token);
      return Right(ProfileEntity.fromModel(model));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, ProfileEntity>> addProfile(
    Map<String, dynamic> data,
    File? photo,
    String token,
  ) async {
    try {
      final ProfileModel model = await dataSource.addProfile(data, photo, token);
      return Right(ProfileEntity.fromModel(model));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, ProfileEntity>> updateProfile(
    int id,
    Map<String, dynamic> data,
    File? photo,
    String token,
  ) async {
    try {
      final ProfileModel model =
          await dataSource.updateProfile(id, data, photo, token);
      return Right(ProfileEntity.fromModel(model));
    } catch (e) {
      return Left(e.toString());
    }
  }
}
