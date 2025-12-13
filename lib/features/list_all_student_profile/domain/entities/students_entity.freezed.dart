// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'students_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$StudentsEntity {
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  DataEntity get data => throw _privateConstructorUsedError;

  /// Create a copy of StudentsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StudentsEntityCopyWith<StudentsEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentsEntityCopyWith<$Res> {
  factory $StudentsEntityCopyWith(
    StudentsEntity value,
    $Res Function(StudentsEntity) then,
  ) = _$StudentsEntityCopyWithImpl<$Res, StudentsEntity>;
  @useResult
  $Res call({String status, String message, DataEntity data});

  $DataEntityCopyWith<$Res> get data;
}

/// @nodoc
class _$StudentsEntityCopyWithImpl<$Res, $Val extends StudentsEntity>
    implements $StudentsEntityCopyWith<$Res> {
  _$StudentsEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StudentsEntity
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
                      as DataEntity,
          )
          as $Val,
    );
  }

  /// Create a copy of StudentsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DataEntityCopyWith<$Res> get data {
    return $DataEntityCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$StudentsEntityImplCopyWith<$Res>
    implements $StudentsEntityCopyWith<$Res> {
  factory _$$StudentsEntityImplCopyWith(
    _$StudentsEntityImpl value,
    $Res Function(_$StudentsEntityImpl) then,
  ) = __$$StudentsEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String status, String message, DataEntity data});

  @override
  $DataEntityCopyWith<$Res> get data;
}

/// @nodoc
class __$$StudentsEntityImplCopyWithImpl<$Res>
    extends _$StudentsEntityCopyWithImpl<$Res, _$StudentsEntityImpl>
    implements _$$StudentsEntityImplCopyWith<$Res> {
  __$$StudentsEntityImplCopyWithImpl(
    _$StudentsEntityImpl _value,
    $Res Function(_$StudentsEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _$StudentsEntityImpl(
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
                  as DataEntity,
      ),
    );
  }
}

/// @nodoc

class _$StudentsEntityImpl implements _StudentsEntity {
  const _$StudentsEntityImpl({
    required this.status,
    required this.message,
    required this.data,
  });

  @override
  final String status;
  @override
  final String message;
  @override
  final DataEntity data;

  @override
  String toString() {
    return 'StudentsEntity(status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentsEntityImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, message, data);

  /// Create a copy of StudentsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentsEntityImplCopyWith<_$StudentsEntityImpl> get copyWith =>
      __$$StudentsEntityImplCopyWithImpl<_$StudentsEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _StudentsEntity implements StudentsEntity {
  const factory _StudentsEntity({
    required final String status,
    required final String message,
    required final DataEntity data,
  }) = _$StudentsEntityImpl;

  @override
  String get status;
  @override
  String get message;
  @override
  DataEntity get data;

  /// Create a copy of StudentsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StudentsEntityImplCopyWith<_$StudentsEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$DataEntity {
  int get id => throw _privateConstructorUsedError;
  String get registerNumber => throw _privateConstructorUsedError;
  String get fullName => throw _privateConstructorUsedError;
  String get sex => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get mobileNumber => throw _privateConstructorUsedError;
  String get dateOfBirth => throw _privateConstructorUsedError;
  int get age => throw _privateConstructorUsedError;
  String get address =>
      throw _privateConstructorUsedError; // required int stateId,
  // required int districtId,
  String get profilePic =>
      throw _privateConstructorUsedError; // required int createdBy,
  // required String createdAt,
  // required String updatedAt,
  String get stateName => throw _privateConstructorUsedError;
  String get districtName => throw _privateConstructorUsedError;

  /// Create a copy of DataEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DataEntityCopyWith<DataEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DataEntityCopyWith<$Res> {
  factory $DataEntityCopyWith(
    DataEntity value,
    $Res Function(DataEntity) then,
  ) = _$DataEntityCopyWithImpl<$Res, DataEntity>;
  @useResult
  $Res call({
    int id,
    String registerNumber,
    String fullName,
    String sex,
    String email,
    String mobileNumber,
    String dateOfBirth,
    int age,
    String address,
    String profilePic,
    String stateName,
    String districtName,
  });
}

/// @nodoc
class _$DataEntityCopyWithImpl<$Res, $Val extends DataEntity>
    implements $DataEntityCopyWith<$Res> {
  _$DataEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DataEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? registerNumber = null,
    Object? fullName = null,
    Object? sex = null,
    Object? email = null,
    Object? mobileNumber = null,
    Object? dateOfBirth = null,
    Object? age = null,
    Object? address = null,
    Object? profilePic = null,
    Object? stateName = null,
    Object? districtName = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            registerNumber: null == registerNumber
                ? _value.registerNumber
                : registerNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            fullName: null == fullName
                ? _value.fullName
                : fullName // ignore: cast_nullable_to_non_nullable
                      as String,
            sex: null == sex
                ? _value.sex
                : sex // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            mobileNumber: null == mobileNumber
                ? _value.mobileNumber
                : mobileNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            dateOfBirth: null == dateOfBirth
                ? _value.dateOfBirth
                : dateOfBirth // ignore: cast_nullable_to_non_nullable
                      as String,
            age: null == age
                ? _value.age
                : age // ignore: cast_nullable_to_non_nullable
                      as int,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            profilePic: null == profilePic
                ? _value.profilePic
                : profilePic // ignore: cast_nullable_to_non_nullable
                      as String,
            stateName: null == stateName
                ? _value.stateName
                : stateName // ignore: cast_nullable_to_non_nullable
                      as String,
            districtName: null == districtName
                ? _value.districtName
                : districtName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DataEntityImplCopyWith<$Res>
    implements $DataEntityCopyWith<$Res> {
  factory _$$DataEntityImplCopyWith(
    _$DataEntityImpl value,
    $Res Function(_$DataEntityImpl) then,
  ) = __$$DataEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String registerNumber,
    String fullName,
    String sex,
    String email,
    String mobileNumber,
    String dateOfBirth,
    int age,
    String address,
    String profilePic,
    String stateName,
    String districtName,
  });
}

/// @nodoc
class __$$DataEntityImplCopyWithImpl<$Res>
    extends _$DataEntityCopyWithImpl<$Res, _$DataEntityImpl>
    implements _$$DataEntityImplCopyWith<$Res> {
  __$$DataEntityImplCopyWithImpl(
    _$DataEntityImpl _value,
    $Res Function(_$DataEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DataEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? registerNumber = null,
    Object? fullName = null,
    Object? sex = null,
    Object? email = null,
    Object? mobileNumber = null,
    Object? dateOfBirth = null,
    Object? age = null,
    Object? address = null,
    Object? profilePic = null,
    Object? stateName = null,
    Object? districtName = null,
  }) {
    return _then(
      _$DataEntityImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        registerNumber: null == registerNumber
            ? _value.registerNumber
            : registerNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _value.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        sex: null == sex
            ? _value.sex
            : sex // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        mobileNumber: null == mobileNumber
            ? _value.mobileNumber
            : mobileNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        dateOfBirth: null == dateOfBirth
            ? _value.dateOfBirth
            : dateOfBirth // ignore: cast_nullable_to_non_nullable
                  as String,
        age: null == age
            ? _value.age
            : age // ignore: cast_nullable_to_non_nullable
                  as int,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        profilePic: null == profilePic
            ? _value.profilePic
            : profilePic // ignore: cast_nullable_to_non_nullable
                  as String,
        stateName: null == stateName
            ? _value.stateName
            : stateName // ignore: cast_nullable_to_non_nullable
                  as String,
        districtName: null == districtName
            ? _value.districtName
            : districtName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$DataEntityImpl implements _DataEntity {
  const _$DataEntityImpl({
    required this.id,
    required this.registerNumber,
    required this.fullName,
    required this.sex,
    required this.email,
    required this.mobileNumber,
    required this.dateOfBirth,
    required this.age,
    required this.address,
    required this.profilePic,
    required this.stateName,
    required this.districtName,
  });

  @override
  final int id;
  @override
  final String registerNumber;
  @override
  final String fullName;
  @override
  final String sex;
  @override
  final String email;
  @override
  final String mobileNumber;
  @override
  final String dateOfBirth;
  @override
  final int age;
  @override
  final String address;
  // required int stateId,
  // required int districtId,
  @override
  final String profilePic;
  // required int createdBy,
  // required String createdAt,
  // required String updatedAt,
  @override
  final String stateName;
  @override
  final String districtName;

  @override
  String toString() {
    return 'DataEntity(id: $id, registerNumber: $registerNumber, fullName: $fullName, sex: $sex, email: $email, mobileNumber: $mobileNumber, dateOfBirth: $dateOfBirth, age: $age, address: $address, profilePic: $profilePic, stateName: $stateName, districtName: $districtName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DataEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.registerNumber, registerNumber) ||
                other.registerNumber == registerNumber) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.sex, sex) || other.sex == sex) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.mobileNumber, mobileNumber) ||
                other.mobileNumber == mobileNumber) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.profilePic, profilePic) ||
                other.profilePic == profilePic) &&
            (identical(other.stateName, stateName) ||
                other.stateName == stateName) &&
            (identical(other.districtName, districtName) ||
                other.districtName == districtName));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    registerNumber,
    fullName,
    sex,
    email,
    mobileNumber,
    dateOfBirth,
    age,
    address,
    profilePic,
    stateName,
    districtName,
  );

  /// Create a copy of DataEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DataEntityImplCopyWith<_$DataEntityImpl> get copyWith =>
      __$$DataEntityImplCopyWithImpl<_$DataEntityImpl>(this, _$identity);
}

abstract class _DataEntity implements DataEntity {
  const factory _DataEntity({
    required final int id,
    required final String registerNumber,
    required final String fullName,
    required final String sex,
    required final String email,
    required final String mobileNumber,
    required final String dateOfBirth,
    required final int age,
    required final String address,
    required final String profilePic,
    required final String stateName,
    required final String districtName,
  }) = _$DataEntityImpl;

  @override
  int get id;
  @override
  String get registerNumber;
  @override
  String get fullName;
  @override
  String get sex;
  @override
  String get email;
  @override
  String get mobileNumber;
  @override
  String get dateOfBirth;
  @override
  int get age;
  @override
  String get address; // required int stateId,
  // required int districtId,
  @override
  String get profilePic; // required int createdBy,
  // required String createdAt,
  // required String updatedAt,
  @override
  String get stateName;
  @override
  String get districtName;

  /// Create a copy of DataEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DataEntityImplCopyWith<_$DataEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
