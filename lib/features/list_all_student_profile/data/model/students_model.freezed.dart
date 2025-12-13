// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'students_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StudentsModel _$StudentsModelFromJson(Map<String, dynamic> json) {
  return _StudentsModel.fromJson(json);
}

/// @nodoc
mixin _$StudentsModel {
  @JsonKey(name: "status")
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: "message")
  String get message => throw _privateConstructorUsedError;
  @JsonKey(name: "data")
  Data get data => throw _privateConstructorUsedError;

  /// Serializes this StudentsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StudentsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StudentsModelCopyWith<StudentsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentsModelCopyWith<$Res> {
  factory $StudentsModelCopyWith(
    StudentsModel value,
    $Res Function(StudentsModel) then,
  ) = _$StudentsModelCopyWithImpl<$Res, StudentsModel>;
  @useResult
  $Res call({
    @JsonKey(name: "status") String status,
    @JsonKey(name: "message") String message,
    @JsonKey(name: "data") Data data,
  });

  $DataCopyWith<$Res> get data;
}

/// @nodoc
class _$StudentsModelCopyWithImpl<$Res, $Val extends StudentsModel>
    implements $StudentsModelCopyWith<$Res> {
  _$StudentsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StudentsModel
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
                      as Data,
          )
          as $Val,
    );
  }

  /// Create a copy of StudentsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DataCopyWith<$Res> get data {
    return $DataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$StudentsModelImplCopyWith<$Res>
    implements $StudentsModelCopyWith<$Res> {
  factory _$$StudentsModelImplCopyWith(
    _$StudentsModelImpl value,
    $Res Function(_$StudentsModelImpl) then,
  ) = __$$StudentsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: "status") String status,
    @JsonKey(name: "message") String message,
    @JsonKey(name: "data") Data data,
  });

  @override
  $DataCopyWith<$Res> get data;
}

/// @nodoc
class __$$StudentsModelImplCopyWithImpl<$Res>
    extends _$StudentsModelCopyWithImpl<$Res, _$StudentsModelImpl>
    implements _$$StudentsModelImplCopyWith<$Res> {
  __$$StudentsModelImplCopyWithImpl(
    _$StudentsModelImpl _value,
    $Res Function(_$StudentsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(
      _$StudentsModelImpl(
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
                  as Data,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentsModelImpl implements _StudentsModel {
  const _$StudentsModelImpl({
    @JsonKey(name: "status") required this.status,
    @JsonKey(name: "message") required this.message,
    @JsonKey(name: "data") required this.data,
  });

  factory _$StudentsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentsModelImplFromJson(json);

  @override
  @JsonKey(name: "status")
  final String status;
  @override
  @JsonKey(name: "message")
  final String message;
  @override
  @JsonKey(name: "data")
  final Data data;

  @override
  String toString() {
    return 'StudentsModel(status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentsModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, data);

  /// Create a copy of StudentsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentsModelImplCopyWith<_$StudentsModelImpl> get copyWith =>
      __$$StudentsModelImplCopyWithImpl<_$StudentsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentsModelImplToJson(this);
  }
}

abstract class _StudentsModel implements StudentsModel {
  const factory _StudentsModel({
    @JsonKey(name: "status") required final String status,
    @JsonKey(name: "message") required final String message,
    @JsonKey(name: "data") required final Data data,
  }) = _$StudentsModelImpl;

  factory _StudentsModel.fromJson(Map<String, dynamic> json) =
      _$StudentsModelImpl.fromJson;

  @override
  @JsonKey(name: "status")
  String get status;
  @override
  @JsonKey(name: "message")
  String get message;
  @override
  @JsonKey(name: "data")
  Data get data;

  /// Create a copy of StudentsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StudentsModelImplCopyWith<_$StudentsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Data _$DataFromJson(Map<String, dynamic> json) {
  return _Data.fromJson(json);
}

/// @nodoc
mixin _$Data {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "register_number")
  String get registerNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "full_name")
  String get fullName => throw _privateConstructorUsedError;
  @JsonKey(name: "sex")
  String get sex => throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: "mobile_number")
  String get mobileNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "date_of_birth")
  String get dateOfBirth => throw _privateConstructorUsedError;
  @JsonKey(name: "age")
  int get age => throw _privateConstructorUsedError;
  @JsonKey(name: "address")
  String get address => throw _privateConstructorUsedError;
  @JsonKey(name: "state_id")
  int get stateId => throw _privateConstructorUsedError;
  @JsonKey(name: "district_id")
  int get districtId => throw _privateConstructorUsedError;
  @JsonKey(name: "profile_pic")
  String get profilePic => throw _privateConstructorUsedError;
  @JsonKey(name: "created_by")
  int get createdBy => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  String get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "state_name")
  String get stateName => throw _privateConstructorUsedError;
  @JsonKey(name: "district_name")
  String get districtName => throw _privateConstructorUsedError;

  /// Serializes this Data to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DataCopyWith<Data> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DataCopyWith<$Res> {
  factory $DataCopyWith(Data value, $Res Function(Data) then) =
      _$DataCopyWithImpl<$Res, Data>;
  @useResult
  $Res call({
    @JsonKey(name: "id") int id,
    @JsonKey(name: "register_number") String registerNumber,
    @JsonKey(name: "full_name") String fullName,
    @JsonKey(name: "sex") String sex,
    @JsonKey(name: "email") String email,
    @JsonKey(name: "mobile_number") String mobileNumber,
    @JsonKey(name: "date_of_birth") String dateOfBirth,
    @JsonKey(name: "age") int age,
    @JsonKey(name: "address") String address,
    @JsonKey(name: "state_id") int stateId,
    @JsonKey(name: "district_id") int districtId,
    @JsonKey(name: "profile_pic") String profilePic,
    @JsonKey(name: "created_by") int createdBy,
    @JsonKey(name: "created_at") String createdAt,
    @JsonKey(name: "updated_at") String updatedAt,
    @JsonKey(name: "state_name") String stateName,
    @JsonKey(name: "district_name") String districtName,
  });
}

/// @nodoc
class _$DataCopyWithImpl<$Res, $Val extends Data>
    implements $DataCopyWith<$Res> {
  _$DataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Data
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
    Object? stateId = null,
    Object? districtId = null,
    Object? profilePic = null,
    Object? createdBy = null,
    Object? createdAt = null,
    Object? updatedAt = null,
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
            stateId: null == stateId
                ? _value.stateId
                : stateId // ignore: cast_nullable_to_non_nullable
                      as int,
            districtId: null == districtId
                ? _value.districtId
                : districtId // ignore: cast_nullable_to_non_nullable
                      as int,
            profilePic: null == profilePic
                ? _value.profilePic
                : profilePic // ignore: cast_nullable_to_non_nullable
                      as String,
            createdBy: null == createdBy
                ? _value.createdBy
                : createdBy // ignore: cast_nullable_to_non_nullable
                      as int,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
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
abstract class _$$DataImplCopyWith<$Res> implements $DataCopyWith<$Res> {
  factory _$$DataImplCopyWith(
    _$DataImpl value,
    $Res Function(_$DataImpl) then,
  ) = __$$DataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: "id") int id,
    @JsonKey(name: "register_number") String registerNumber,
    @JsonKey(name: "full_name") String fullName,
    @JsonKey(name: "sex") String sex,
    @JsonKey(name: "email") String email,
    @JsonKey(name: "mobile_number") String mobileNumber,
    @JsonKey(name: "date_of_birth") String dateOfBirth,
    @JsonKey(name: "age") int age,
    @JsonKey(name: "address") String address,
    @JsonKey(name: "state_id") int stateId,
    @JsonKey(name: "district_id") int districtId,
    @JsonKey(name: "profile_pic") String profilePic,
    @JsonKey(name: "created_by") int createdBy,
    @JsonKey(name: "created_at") String createdAt,
    @JsonKey(name: "updated_at") String updatedAt,
    @JsonKey(name: "state_name") String stateName,
    @JsonKey(name: "district_name") String districtName,
  });
}

/// @nodoc
class __$$DataImplCopyWithImpl<$Res>
    extends _$DataCopyWithImpl<$Res, _$DataImpl>
    implements _$$DataImplCopyWith<$Res> {
  __$$DataImplCopyWithImpl(_$DataImpl _value, $Res Function(_$DataImpl) _then)
    : super(_value, _then);

  /// Create a copy of Data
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
    Object? stateId = null,
    Object? districtId = null,
    Object? profilePic = null,
    Object? createdBy = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? stateName = null,
    Object? districtName = null,
  }) {
    return _then(
      _$DataImpl(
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
        stateId: null == stateId
            ? _value.stateId
            : stateId // ignore: cast_nullable_to_non_nullable
                  as int,
        districtId: null == districtId
            ? _value.districtId
            : districtId // ignore: cast_nullable_to_non_nullable
                  as int,
        profilePic: null == profilePic
            ? _value.profilePic
            : profilePic // ignore: cast_nullable_to_non_nullable
                  as String,
        createdBy: null == createdBy
            ? _value.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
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
@JsonSerializable()
class _$DataImpl implements _Data {
  const _$DataImpl({
    @JsonKey(name: "id") required this.id,
    @JsonKey(name: "register_number") required this.registerNumber,
    @JsonKey(name: "full_name") required this.fullName,
    @JsonKey(name: "sex") required this.sex,
    @JsonKey(name: "email") required this.email,
    @JsonKey(name: "mobile_number") required this.mobileNumber,
    @JsonKey(name: "date_of_birth") required this.dateOfBirth,
    @JsonKey(name: "age") required this.age,
    @JsonKey(name: "address") required this.address,
    @JsonKey(name: "state_id") required this.stateId,
    @JsonKey(name: "district_id") required this.districtId,
    @JsonKey(name: "profile_pic") required this.profilePic,
    @JsonKey(name: "created_by") required this.createdBy,
    @JsonKey(name: "created_at") required this.createdAt,
    @JsonKey(name: "updated_at") required this.updatedAt,
    @JsonKey(name: "state_name") required this.stateName,
    @JsonKey(name: "district_name") required this.districtName,
  });

  factory _$DataImpl.fromJson(Map<String, dynamic> json) =>
      _$$DataImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "register_number")
  final String registerNumber;
  @override
  @JsonKey(name: "full_name")
  final String fullName;
  @override
  @JsonKey(name: "sex")
  final String sex;
  @override
  @JsonKey(name: "email")
  final String email;
  @override
  @JsonKey(name: "mobile_number")
  final String mobileNumber;
  @override
  @JsonKey(name: "date_of_birth")
  final String dateOfBirth;
  @override
  @JsonKey(name: "age")
  final int age;
  @override
  @JsonKey(name: "address")
  final String address;
  @override
  @JsonKey(name: "state_id")
  final int stateId;
  @override
  @JsonKey(name: "district_id")
  final int districtId;
  @override
  @JsonKey(name: "profile_pic")
  final String profilePic;
  @override
  @JsonKey(name: "created_by")
  final int createdBy;
  @override
  @JsonKey(name: "created_at")
  final String createdAt;
  @override
  @JsonKey(name: "updated_at")
  final String updatedAt;
  @override
  @JsonKey(name: "state_name")
  final String stateName;
  @override
  @JsonKey(name: "district_name")
  final String districtName;

  @override
  String toString() {
    return 'Data(id: $id, registerNumber: $registerNumber, fullName: $fullName, sex: $sex, email: $email, mobileNumber: $mobileNumber, dateOfBirth: $dateOfBirth, age: $age, address: $address, stateId: $stateId, districtId: $districtId, profilePic: $profilePic, createdBy: $createdBy, createdAt: $createdAt, updatedAt: $updatedAt, stateName: $stateName, districtName: $districtName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DataImpl &&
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
            (identical(other.stateId, stateId) || other.stateId == stateId) &&
            (identical(other.districtId, districtId) ||
                other.districtId == districtId) &&
            (identical(other.profilePic, profilePic) ||
                other.profilePic == profilePic) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.stateName, stateName) ||
                other.stateName == stateName) &&
            (identical(other.districtName, districtName) ||
                other.districtName == districtName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    stateId,
    districtId,
    profilePic,
    createdBy,
    createdAt,
    updatedAt,
    stateName,
    districtName,
  );

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DataImplCopyWith<_$DataImpl> get copyWith =>
      __$$DataImplCopyWithImpl<_$DataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DataImplToJson(this);
  }
}

abstract class _Data implements Data {
  const factory _Data({
    @JsonKey(name: "id") required final int id,
    @JsonKey(name: "register_number") required final String registerNumber,
    @JsonKey(name: "full_name") required final String fullName,
    @JsonKey(name: "sex") required final String sex,
    @JsonKey(name: "email") required final String email,
    @JsonKey(name: "mobile_number") required final String mobileNumber,
    @JsonKey(name: "date_of_birth") required final String dateOfBirth,
    @JsonKey(name: "age") required final int age,
    @JsonKey(name: "address") required final String address,
    @JsonKey(name: "state_id") required final int stateId,
    @JsonKey(name: "district_id") required final int districtId,
    @JsonKey(name: "profile_pic") required final String profilePic,
    @JsonKey(name: "created_by") required final int createdBy,
    @JsonKey(name: "created_at") required final String createdAt,
    @JsonKey(name: "updated_at") required final String updatedAt,
    @JsonKey(name: "state_name") required final String stateName,
    @JsonKey(name: "district_name") required final String districtName,
  }) = _$DataImpl;

  factory _Data.fromJson(Map<String, dynamic> json) = _$DataImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "register_number")
  String get registerNumber;
  @override
  @JsonKey(name: "full_name")
  String get fullName;
  @override
  @JsonKey(name: "sex")
  String get sex;
  @override
  @JsonKey(name: "email")
  String get email;
  @override
  @JsonKey(name: "mobile_number")
  String get mobileNumber;
  @override
  @JsonKey(name: "date_of_birth")
  String get dateOfBirth;
  @override
  @JsonKey(name: "age")
  int get age;
  @override
  @JsonKey(name: "address")
  String get address;
  @override
  @JsonKey(name: "state_id")
  int get stateId;
  @override
  @JsonKey(name: "district_id")
  int get districtId;
  @override
  @JsonKey(name: "profile_pic")
  String get profilePic;
  @override
  @JsonKey(name: "created_by")
  int get createdBy;
  @override
  @JsonKey(name: "created_at")
  String get createdAt;
  @override
  @JsonKey(name: "updated_at")
  String get updatedAt;
  @override
  @JsonKey(name: "state_name")
  String get stateName;
  @override
  @JsonKey(name: "district_name")
  String get districtName;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DataImplCopyWith<_$DataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
