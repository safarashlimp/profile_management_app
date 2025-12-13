import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile_management_app/features/login_in/data/models/login_model.dart';
part 'login_entity.freezed.dart';

@freezed
class LoginEntity with _$LoginEntity {
  const factory LoginEntity({
    required String status,
    required String message,
    required DataEntity data,
  }) = _LoginEntity;
  factory LoginEntity.fromModel(LoginModel model) => LoginEntity(
    status: model.status,
    message: model.message,
    data: DataEntity.fromModel(model.data),
  );
}

@freezed
class DataEntity with _$DataEntity {
  const factory DataEntity({required String token, required User user}) =
      _DataEntity;
  factory DataEntity.fromModel(Data model) =>
      DataEntity(token: model.token, user: model.user);
}

@freezed
class UserEntity with _$UserEntity {
  const factory UserEntity({
    required int id,

    required String fullName,
    required String email,
  }) = _UserEntity;
  factory UserEntity.fromModel(User model) =>
      UserEntity(id: model.id, fullName: model.fullName, email: model.email);
}
