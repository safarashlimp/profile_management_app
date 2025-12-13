// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_entitiy.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SignUpEntityImpl _$$SignUpEntityImplFromJson(Map<String, dynamic> json) =>
    _$SignUpEntityImpl(
      status: json['status'] as String,
      message: json['message'] as String,
      data: DatasEntity.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SignUpEntityImplToJson(_$SignUpEntityImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_$DatasEntityImpl _$$DatasEntityImplFromJson(Map<String, dynamic> json) =>
    _$DatasEntityImpl(
      userId: UserIdEntity.fromJson(json['userId'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$DatasEntityImplToJson(_$DatasEntityImpl instance) =>
    <String, dynamic>{'userId': instance.userId};

_$UserIdEntityImpl _$$UserIdEntityImplFromJson(Map<String, dynamic> json) =>
    _$UserIdEntityImpl(message: json['message'] as String);

Map<String, dynamic> _$$UserIdEntityImplToJson(_$UserIdEntityImpl instance) =>
    <String, dynamic>{'message': instance.message};
