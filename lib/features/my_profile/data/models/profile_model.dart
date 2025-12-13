import 'package:freezed_annotation/freezed_annotation.dart';
part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
class ProfileModel with _$ProfileModel {
    const factory ProfileModel({
        @JsonKey(name: "status")
        required String status,
        @JsonKey(name: "message")
        required String message,
        @JsonKey(name: "data")
        required Data data,
    }) = _ProfileModel;
     factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);
}

@freezed
class Data with _$Data {
    const factory Data({
        @JsonKey(name: "id")
        required int id,
        @JsonKey(name: "full_name")
        required String fullName,
        @JsonKey(name: "email")
        required String email,
        @JsonKey(name: "phone")
        required String phone,
        @JsonKey(name: "password")
        required String password,
        @JsonKey(name: "date_of_birth")
        required String dateOfBirth,
        @JsonKey(name: "profile_pic")
        required String profilePic,
        @JsonKey(name: "created_at")
        required String createdAt,
        @JsonKey(name: "updated_at")
        required String updatedAt,
    }) = _Data;
    factory Data.fromJson(Map<String, dynamic> json) =>
      _$DataFromJson(json);
}