// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'students_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentsModelImpl _$$StudentsModelImplFromJson(Map<String, dynamic> json) =>
    _$StudentsModelImpl(
      status: json['status'] as String,
      message: json['message'] as String,
      data: Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$StudentsModelImplToJson(_$StudentsModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_$DataImpl _$$DataImplFromJson(Map<String, dynamic> json) => _$DataImpl(
  id: (json['id'] as num).toInt(),
  registerNumber: json['register_number'] as String,
  fullName: json['full_name'] as String,
  sex: json['sex'] as String,
  email: json['email'] as String,
  mobileNumber: json['mobile_number'] as String,
  dateOfBirth: json['date_of_birth'] as String,
  age: (json['age'] as num).toInt(),
  address: json['address'] as String,
  stateId: (json['state_id'] as num).toInt(),
  districtId: (json['district_id'] as num).toInt(),
  profilePic: json['profile_pic'] as String,
  createdBy: (json['created_by'] as num).toInt(),
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
  stateName: json['state_name'] as String,
  districtName: json['district_name'] as String,
);

Map<String, dynamic> _$$DataImplToJson(_$DataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'register_number': instance.registerNumber,
      'full_name': instance.fullName,
      'sex': instance.sex,
      'email': instance.email,
      'mobile_number': instance.mobileNumber,
      'date_of_birth': instance.dateOfBirth,
      'age': instance.age,
      'address': instance.address,
      'state_id': instance.stateId,
      'district_id': instance.districtId,
      'profile_pic': instance.profilePic,
      'created_by': instance.createdBy,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'state_name': instance.stateName,
      'district_name': instance.districtName,
    };
