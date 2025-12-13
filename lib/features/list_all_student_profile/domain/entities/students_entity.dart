import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile_management_app/features/list_all_student_profile/data/model/students_model.dart';
part 'students_entity.freezed.dart';

@freezed
class StudentsEntity with _$StudentsEntity {
  const factory StudentsEntity({
    required String status,
    required String message,
    required DataEntity data,
  }) = _StudentsEntity;
  factory StudentsEntity.fromModel(StudentsModel model) => StudentsEntity(
    status: model.status,
    message: model.message,
    data: DataEntity.fromModel(model.data),
  );
}

@freezed
class DataEntity with _$DataEntity {
  const factory DataEntity({
    required int id,
    required String registerNumber,
    required String fullName,
    required String sex,
    required String email,
    required String mobileNumber,
    required String dateOfBirth,
    required int age,
    required String address,
    // required int stateId,
    // required int districtId,
    required String profilePic,
    // required int createdBy,
    // required String createdAt,
    // required String updatedAt,
    required String stateName,
    required String districtName,
  }) = _DataEntity;
  factory DataEntity.fromModel(Data model) => DataEntity(
    id: model.id,
    fullName: model.email,
    email: model.email,
    dateOfBirth: model.dateOfBirth,
    address: model.address,
    age: model.age,
    // createdAt: model.createdAt,
    // createdBy: model.createdBy,
    //  districtId: model.districtId,
    districtName: model.districtName,
    mobileNumber: model.mobileNumber,
    registerNumber: model.registerNumber,
    sex: model.sex,
    // stateId: model.stateId,
    stateName: model.stateName,

    //updatedAt: model.updatedAt,
    profilePic: model.profilePic,
  );
}
