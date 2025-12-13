import 'package:freezed_annotation/freezed_annotation.dart';
part 'sign_up_model.freezed.dart';
part 'sign_up_model.g.dart';

@freezed
class SignUpModel with _$SignUpModel {
    const factory SignUpModel({
        @JsonKey(name: "status")
        required String status,
        @JsonKey(name: "message")
        required String message,
        @JsonKey(name: "data")
        required Datas data,
    }) = _SignUpModel;
     factory SignUpModel.fromJson(Map<String, dynamic> json) =>
      _$SignUpModelFromJson(json);
}

@freezed
class Datas with _$Datas {
    const factory Datas({
        @JsonKey(name: "userId")
        required UserId userId,
    }) = _Datas;
    factory Datas.fromJson(Map<String, dynamic> json) =>
      _$DatasFromJson(json);
}

@freezed
class UserId with _$UserId {
    const factory UserId({
        @JsonKey(name: "message")
        required String message,
    }) = _UserId;
    factory UserId.fromJson(Map<String, dynamic> json) =>
      _$UserIdFromJson(json);
}