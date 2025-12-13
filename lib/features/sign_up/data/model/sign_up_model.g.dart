// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SignUpModelImpl _$$SignUpModelImplFromJson(Map<String, dynamic> json) =>
    _$SignUpModelImpl(
      status: json['status'] as String,
      message: json['message'] as String,
      data: Datas.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SignUpModelImplToJson(_$SignUpModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_$DatasImpl _$$DatasImplFromJson(Map<String, dynamic> json) => _$DatasImpl(
  userId: UserId.fromJson(json['userId'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$DatasImplToJson(_$DatasImpl instance) =>
    <String, dynamic>{'userId': instance.userId};

_$UserIdImpl _$$UserIdImplFromJson(Map<String, dynamic> json) =>
    _$UserIdImpl(message: json['message'] as String);

Map<String, dynamic> _$$UserIdImplToJson(_$UserIdImpl instance) =>
    <String, dynamic>{'message': instance.message};
