import 'package:freezed_annotation/freezed_annotation.dart';
part 'students_model.freezed.dart';
part 'students_model.g.dart';

@freezed
class StudentsModel with _$StudentsModel {
    const factory StudentsModel({  
            @JsonKey(name: "status")
        required String status,
        @JsonKey(name: "message")
        required String message,
        @JsonKey(name: "data")
        required Data data,
    }) = _StudentsModel;
      factory StudentsModel.fromJson(Map<String, dynamic> json) =>
      _$StudentsModelFromJson(json);
}

@freezed
class Data with _$Data {
    const factory Data({
        @JsonKey(name: "id")
        required int id,
        @JsonKey(name: "register_number")
        required String registerNumber,
        @JsonKey(name: "full_name")
        required String fullName,
        @JsonKey(name: "sex")
        required String sex,
        @JsonKey(name: "email")
        required String email,
        @JsonKey(name: "mobile_number")
        required String mobileNumber,
        @JsonKey(name: "date_of_birth")
        required String dateOfBirth,
        @JsonKey(name: "age")
        required int age,
        @JsonKey(name: "address")
        required String address,
        @JsonKey(name: "state_id")
        required int stateId,
        @JsonKey(name: "district_id")
        required int districtId,
        @JsonKey(name: "profile_pic")
        required String profilePic,
        @JsonKey(name: "created_by")
        required int createdBy,
        @JsonKey(name: "created_at")
        required String createdAt,
        @JsonKey(name: "updated_at")
        required String updatedAt,
        @JsonKey(name: "state_name")
        required String stateName,
        @JsonKey(name: "district_name")
        required String districtName,
    }) = _Data;
    factory Data.fromJson(Map<String, dynamic> json) =>
      _$DataFromJson(json);
}
