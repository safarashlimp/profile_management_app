// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_entitiy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SignUpEntity _$SignUpEntityFromJson(Map<String, dynamic> json) {
  return _SignUpEntity.fromJson(json);
}

/// @nodoc
mixin _$SignUpEntity {
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  DatasEntity get data => throw _privateConstructorUsedError;

  /// Serializes this SignUpEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SignUpEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SignUpEntityCopyWith<SignUpEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SignUpEntityCopyWith<$Res> {
  factory $SignUpEntityCopyWith(
    SignUpEntity value,
    $Res Function(SignUpEntity) then,
  ) = _$SignUpEntityCopyWithImpl<$Res, SignUpEntity>;
  @useResult
  $Res call({String status, String message, DatasEntity data});

  $DatasEntityCopyWith<$Res> get data;
}

/// @nodoc
class _$SignUpEntityCopyWithImpl<$Res, $Val extends SignUpEntity>
    implements $SignUpEntityCopyWith<$Res> {
  _$SignUpEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SignUpEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as DatasEntity,
          )
          as $Val,
    );
  }

  /// Create a copy of SignUpEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DatasEntityCopyWith<$Res> get data {
    return $DatasEntityCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SignUpEntityImplCopyWith<$Res>
    implements $SignUpEntityCopyWith<$Res> {
  factory _$$SignUpEntityImplCopyWith(
    _$SignUpEntityImpl value,
    $Res Function(_$SignUpEntityImpl) then,
  ) = __$$SignUpEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String status, String message, DatasEntity data});

  @override
  $DatasEntityCopyWith<$Res> get data;
}

/// @nodoc
class __$$SignUpEntityImplCopyWithImpl<$Res>
    extends _$SignUpEntityCopyWithImpl<$Res, _$SignUpEntityImpl>
    implements _$$SignUpEntityImplCopyWith<$Res> {
  __$$SignUpEntityImplCopyWithImpl(
    _$SignUpEntityImpl _value,
    $Res Function(_$SignUpEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SignUpEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _$SignUpEntityImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as DatasEntity,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SignUpEntityImpl implements _SignUpEntity {
  const _$SignUpEntityImpl({
    required this.status,
    required this.message,
    required this.data,
  });

  factory _$SignUpEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$SignUpEntityImplFromJson(json);

  @override
  final String status;
  @override
  final String message;
  @override
  final DatasEntity data;

  @override
  String toString() {
    return 'SignUpEntity(status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignUpEntityImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, data);

  /// Create a copy of SignUpEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignUpEntityImplCopyWith<_$SignUpEntityImpl> get copyWith =>
      __$$SignUpEntityImplCopyWithImpl<_$SignUpEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SignUpEntityImplToJson(this);
  }
}

abstract class _SignUpEntity implements SignUpEntity {
  const factory _SignUpEntity({
    required final String status,
    required final String message,
    required final DatasEntity data,
  }) = _$SignUpEntityImpl;

  factory _SignUpEntity.fromJson(Map<String, dynamic> json) =
      _$SignUpEntityImpl.fromJson;

  @override
  String get status;
  @override
  String get message;
  @override
  DatasEntity get data;

  /// Create a copy of SignUpEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignUpEntityImplCopyWith<_$SignUpEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DatasEntity _$DatasEntityFromJson(Map<String, dynamic> json) {
  return _DatasEntity.fromJson(json);
}

/// @nodoc
mixin _$DatasEntity {
  UserIdEntity get userId => throw _privateConstructorUsedError;

  /// Serializes this DatasEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DatasEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DatasEntityCopyWith<DatasEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DatasEntityCopyWith<$Res> {
  factory $DatasEntityCopyWith(
    DatasEntity value,
    $Res Function(DatasEntity) then,
  ) = _$DatasEntityCopyWithImpl<$Res, DatasEntity>;
  @useResult
  $Res call({UserIdEntity userId});

  $UserIdEntityCopyWith<$Res> get userId;
}

/// @nodoc
class _$DatasEntityCopyWithImpl<$Res, $Val extends DatasEntity>
    implements $DatasEntityCopyWith<$Res> {
  _$DatasEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DatasEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null}) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as UserIdEntity,
          )
          as $Val,
    );
  }

  /// Create a copy of DatasEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserIdEntityCopyWith<$Res> get userId {
    return $UserIdEntityCopyWith<$Res>(_value.userId, (value) {
      return _then(_value.copyWith(userId: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DatasEntityImplCopyWith<$Res>
    implements $DatasEntityCopyWith<$Res> {
  factory _$$DatasEntityImplCopyWith(
    _$DatasEntityImpl value,
    $Res Function(_$DatasEntityImpl) then,
  ) = __$$DatasEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({UserIdEntity userId});

  @override
  $UserIdEntityCopyWith<$Res> get userId;
}

/// @nodoc
class __$$DatasEntityImplCopyWithImpl<$Res>
    extends _$DatasEntityCopyWithImpl<$Res, _$DatasEntityImpl>
    implements _$$DatasEntityImplCopyWith<$Res> {
  __$$DatasEntityImplCopyWithImpl(
    _$DatasEntityImpl _value,
    $Res Function(_$DatasEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DatasEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null}) {
    return _then(
      _$DatasEntityImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as UserIdEntity,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DatasEntityImpl implements _DatasEntity {
  const _$DatasEntityImpl({required this.userId});

  factory _$DatasEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$DatasEntityImplFromJson(json);

  @override
  final UserIdEntity userId;

  @override
  String toString() {
    return 'DatasEntity(userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DatasEntityImpl &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId);

  /// Create a copy of DatasEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DatasEntityImplCopyWith<_$DatasEntityImpl> get copyWith =>
      __$$DatasEntityImplCopyWithImpl<_$DatasEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DatasEntityImplToJson(this);
  }
}

abstract class _DatasEntity implements DatasEntity {
  const factory _DatasEntity({required final UserIdEntity userId}) =
      _$DatasEntityImpl;

  factory _DatasEntity.fromJson(Map<String, dynamic> json) =
      _$DatasEntityImpl.fromJson;

  @override
  UserIdEntity get userId;

  /// Create a copy of DatasEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DatasEntityImplCopyWith<_$DatasEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserIdEntity _$UserIdEntityFromJson(Map<String, dynamic> json) {
  return _UserIdEntity.fromJson(json);
}

/// @nodoc
mixin _$UserIdEntity {
  String get message => throw _privateConstructorUsedError;

  /// Serializes this UserIdEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserIdEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserIdEntityCopyWith<UserIdEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserIdEntityCopyWith<$Res> {
  factory $UserIdEntityCopyWith(
    UserIdEntity value,
    $Res Function(UserIdEntity) then,
  ) = _$UserIdEntityCopyWithImpl<$Res, UserIdEntity>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$UserIdEntityCopyWithImpl<$Res, $Val extends UserIdEntity>
    implements $UserIdEntityCopyWith<$Res> {
  _$UserIdEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserIdEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _value.copyWith(
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserIdEntityImplCopyWith<$Res>
    implements $UserIdEntityCopyWith<$Res> {
  factory _$$UserIdEntityImplCopyWith(
    _$UserIdEntityImpl value,
    $Res Function(_$UserIdEntityImpl) then,
  ) = __$$UserIdEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$UserIdEntityImplCopyWithImpl<$Res>
    extends _$UserIdEntityCopyWithImpl<$Res, _$UserIdEntityImpl>
    implements _$$UserIdEntityImplCopyWith<$Res> {
  __$$UserIdEntityImplCopyWithImpl(
    _$UserIdEntityImpl _value,
    $Res Function(_$UserIdEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserIdEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _$UserIdEntityImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserIdEntityImpl implements _UserIdEntity {
  const _$UserIdEntityImpl({required this.message});

  factory _$UserIdEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserIdEntityImplFromJson(json);

  @override
  final String message;

  @override
  String toString() {
    return 'UserIdEntity(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserIdEntityImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of UserIdEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserIdEntityImplCopyWith<_$UserIdEntityImpl> get copyWith =>
      __$$UserIdEntityImplCopyWithImpl<_$UserIdEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserIdEntityImplToJson(this);
  }
}

abstract class _UserIdEntity implements UserIdEntity {
  const factory _UserIdEntity({required final String message}) =
      _$UserIdEntityImpl;

  factory _UserIdEntity.fromJson(Map<String, dynamic> json) =
      _$UserIdEntityImpl.fromJson;

  @override
  String get message;

  /// Create a copy of UserIdEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserIdEntityImplCopyWith<_$UserIdEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
