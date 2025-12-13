import 'package:freezed_annotation/freezed_annotation.dart';
part 'login_model.freezed.dart';
part 'login_model.g.dart';

@freezed
class LoginModel with _$LoginModel {
    const factory LoginModel({
        @JsonKey(name: "status")
        required String status,
        @JsonKey(name: "message")
        required String message,
        @JsonKey(name: "data")
        required Data data,
    }) = _LoginModel;
     factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);
}

@freezed
class Data with _$Data {
    const factory Data({
        @JsonKey(name: "token")
        required String token,
        @JsonKey(name: "user")
        required User user,
    }) = _Data;
     factory Data.fromJson(Map<String, dynamic> json) =>
      _$DataFromJson(json);
}

@freezed
class User with _$User {
    const factory User({
        @JsonKey(name: "id")
        required int id,
        @JsonKey(name: "full_name")
        required String fullName,
        @JsonKey(name: "email")
        required String email,
    }) = _User;
     factory User.fromJson(Map<String, dynamic> json) =>
      _$UserFromJson(json);
}

