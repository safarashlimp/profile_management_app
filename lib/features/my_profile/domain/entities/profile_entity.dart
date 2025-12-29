import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile_management_app/features/my_profile/data/models/profile_model.dart';
part 'profile_entity.freezed.dart';

@freezed
class ProfileEntity with _$ProfileEntity {
  const factory ProfileEntity({
    required String status,
    required String message,
    required DataEntity data,
  }) = _ProfileModel;
  factory ProfileEntity.fromModel(ProfileModel model) => ProfileEntity(
    status: model.status,
    message: model.message,
    data: DataEntity.fromModel(model.data),
  );
}

@freezed
class DataEntity with _$DataEntity {
  const factory DataEntity({
   required int id,
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String dateOfBirth,
    required String profilePic,
    // required String createdAt,
    // required String updatedAt,
  }) = _DataEntity;
  factory DataEntity.fromModel(Data model) => DataEntity(
    id: model.id,
    fullName: model.fullName,
    email: model.email,
    dateOfBirth: model.dateOfBirth,
    password: model.password,
    phone: model.phone,
    profilePic: model.profilePic,
    // createdAt: model.createdAt,
    // updatedAt: model.updatedAt,
  );
}
