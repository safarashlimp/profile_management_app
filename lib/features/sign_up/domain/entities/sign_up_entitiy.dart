import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile_management_app/features/sign_up/data/model/sign_up_model.dart';

part 'sign_up_entitiy.freezed.dart';
part 'sign_up_entitiy.g.dart';

@freezed
class SignUpEntity with _$SignUpEntity {
  const factory SignUpEntity({
    required String status,
    required String message,
    required DatasEntity data,
  }) = _SignUpEntity;

  factory SignUpEntity.fromModel(SignUpModel model) => SignUpEntity(
    status: model.status,
    message: model.message,
    data: DatasEntity.fromModel(model.data),
  );

  factory SignUpEntity.fromJson(Map<String, dynamic> json) =>
      _$SignUpEntityFromJson(json);
}

@freezed
class DatasEntity with _$DatasEntity {
  const factory DatasEntity({required UserIdEntity userId}) = _DatasEntity;

  factory DatasEntity.fromModel(Datas model) =>
      DatasEntity(userId: UserIdEntity.fromModel(model.userId));

  factory DatasEntity.fromJson(Map<String, dynamic> json) =>
      _$DatasEntityFromJson(json);
}

@freezed
class UserIdEntity with _$UserIdEntity {
  const factory UserIdEntity({required String message}) = _UserIdEntity;

  factory UserIdEntity.fromModel(UserId model) =>
      UserIdEntity(message: model.message);

  factory UserIdEntity.fromJson(Map<String, dynamic> json) =>
      _$UserIdEntityFromJson(json);
}
