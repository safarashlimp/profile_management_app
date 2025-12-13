import 'package:dartz/dartz.dart';
import 'package:profile_management_app/features/my_profile/domain/entities/profile_entity.dart';

import 'dart:io';

abstract class ProfileRepository {
  Future<Either<String,ProfileEntity>> getProfile(String token);
  Future<Either<String,ProfileEntity>> addProfile(
    Map<String, dynamic> data,
    File? photo,
    String token,
  );
  Future<Either<String,ProfileEntity>>updateProfile(
    int id,
    Map<String, dynamic> data,
    File? photo,
    String token,
  );
}
