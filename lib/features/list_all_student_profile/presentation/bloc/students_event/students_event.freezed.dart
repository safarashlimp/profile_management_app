// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'students_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$StudentsEvent {
  String get token => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token, String query) getStudents,
    required TResult Function(int id, String token) getStudentById,
    required TResult Function(
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )
    addStudent,
    required TResult Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )
    updateStudent,
    required TResult Function(int id, String token) deleteStudent,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token, String query)? getStudents,
    TResult? Function(int id, String token)? getStudentById,
    TResult? Function(
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    addStudent,
    TResult? Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    updateStudent,
    TResult? Function(int id, String token)? deleteStudent,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token, String query)? getStudents,
    TResult Function(int id, String token)? getStudentById,
    TResult Function(Map<String, dynamic> data, File? profilePic, String token)?
    addStudent,
    TResult Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    updateStudent,
    TResult Function(int id, String token)? deleteStudent,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetStudents value) getStudents,
    required TResult Function(GetStudentById value) getStudentById,
    required TResult Function(AddStudent value) addStudent,
    required TResult Function(UpdateStudent value) updateStudent,
    required TResult Function(DeleteStudent value) deleteStudent,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetStudents value)? getStudents,
    TResult? Function(GetStudentById value)? getStudentById,
    TResult? Function(AddStudent value)? addStudent,
    TResult? Function(UpdateStudent value)? updateStudent,
    TResult? Function(DeleteStudent value)? deleteStudent,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetStudents value)? getStudents,
    TResult Function(GetStudentById value)? getStudentById,
    TResult Function(AddStudent value)? addStudent,
    TResult Function(UpdateStudent value)? updateStudent,
    TResult Function(DeleteStudent value)? deleteStudent,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StudentsEventCopyWith<StudentsEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentsEventCopyWith<$Res> {
  factory $StudentsEventCopyWith(
    StudentsEvent value,
    $Res Function(StudentsEvent) then,
  ) = _$StudentsEventCopyWithImpl<$Res, StudentsEvent>;
  @useResult
  $Res call({String token});
}

/// @nodoc
class _$StudentsEventCopyWithImpl<$Res, $Val extends StudentsEvent>
    implements $StudentsEventCopyWith<$Res> {
  _$StudentsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? token = null}) {
    return _then(
      _value.copyWith(
            token: null == token
                ? _value.token
                : token // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GetStudentsImplCopyWith<$Res>
    implements $StudentsEventCopyWith<$Res> {
  factory _$$GetStudentsImplCopyWith(
    _$GetStudentsImpl value,
    $Res Function(_$GetStudentsImpl) then,
  ) = __$$GetStudentsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String token, String query});
}

/// @nodoc
class __$$GetStudentsImplCopyWithImpl<$Res>
    extends _$StudentsEventCopyWithImpl<$Res, _$GetStudentsImpl>
    implements _$$GetStudentsImplCopyWith<$Res> {
  __$$GetStudentsImplCopyWithImpl(
    _$GetStudentsImpl _value,
    $Res Function(_$GetStudentsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? token = null, Object? query = null}) {
    return _then(
      _$GetStudentsImpl(
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
        query: null == query
            ? _value.query
            : query // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$GetStudentsImpl implements GetStudents {
  const _$GetStudentsImpl({required this.token, this.query = ""});

  @override
  final String token;
  @override
  @JsonKey()
  final String query;

  @override
  String toString() {
    return 'StudentsEvent.getStudents(token: $token, query: $query)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetStudentsImpl &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, token, query);

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetStudentsImplCopyWith<_$GetStudentsImpl> get copyWith =>
      __$$GetStudentsImplCopyWithImpl<_$GetStudentsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token, String query) getStudents,
    required TResult Function(int id, String token) getStudentById,
    required TResult Function(
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )
    addStudent,
    required TResult Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )
    updateStudent,
    required TResult Function(int id, String token) deleteStudent,
  }) {
    return getStudents(token, query);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token, String query)? getStudents,
    TResult? Function(int id, String token)? getStudentById,
    TResult? Function(
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    addStudent,
    TResult? Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    updateStudent,
    TResult? Function(int id, String token)? deleteStudent,
  }) {
    return getStudents?.call(token, query);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token, String query)? getStudents,
    TResult Function(int id, String token)? getStudentById,
    TResult Function(Map<String, dynamic> data, File? profilePic, String token)?
    addStudent,
    TResult Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    updateStudent,
    TResult Function(int id, String token)? deleteStudent,
    required TResult orElse(),
  }) {
    if (getStudents != null) {
      return getStudents(token, query);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetStudents value) getStudents,
    required TResult Function(GetStudentById value) getStudentById,
    required TResult Function(AddStudent value) addStudent,
    required TResult Function(UpdateStudent value) updateStudent,
    required TResult Function(DeleteStudent value) deleteStudent,
  }) {
    return getStudents(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetStudents value)? getStudents,
    TResult? Function(GetStudentById value)? getStudentById,
    TResult? Function(AddStudent value)? addStudent,
    TResult? Function(UpdateStudent value)? updateStudent,
    TResult? Function(DeleteStudent value)? deleteStudent,
  }) {
    return getStudents?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetStudents value)? getStudents,
    TResult Function(GetStudentById value)? getStudentById,
    TResult Function(AddStudent value)? addStudent,
    TResult Function(UpdateStudent value)? updateStudent,
    TResult Function(DeleteStudent value)? deleteStudent,
    required TResult orElse(),
  }) {
    if (getStudents != null) {
      return getStudents(this);
    }
    return orElse();
  }
}

abstract class GetStudents implements StudentsEvent {
  const factory GetStudents({required final String token, final String query}) =
      _$GetStudentsImpl;

  @override
  String get token;
  String get query;

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetStudentsImplCopyWith<_$GetStudentsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetStudentByIdImplCopyWith<$Res>
    implements $StudentsEventCopyWith<$Res> {
  factory _$$GetStudentByIdImplCopyWith(
    _$GetStudentByIdImpl value,
    $Res Function(_$GetStudentByIdImpl) then,
  ) = __$$GetStudentByIdImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String token});
}

/// @nodoc
class __$$GetStudentByIdImplCopyWithImpl<$Res>
    extends _$StudentsEventCopyWithImpl<$Res, _$GetStudentByIdImpl>
    implements _$$GetStudentByIdImplCopyWith<$Res> {
  __$$GetStudentByIdImplCopyWithImpl(
    _$GetStudentByIdImpl _value,
    $Res Function(_$GetStudentByIdImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? token = null}) {
    return _then(
      _$GetStudentByIdImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$GetStudentByIdImpl implements GetStudentById {
  const _$GetStudentByIdImpl({required this.id, required this.token});

  @override
  final int id;
  @override
  final String token;

  @override
  String toString() {
    return 'StudentsEvent.getStudentById(id: $id, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetStudentByIdImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, token);

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetStudentByIdImplCopyWith<_$GetStudentByIdImpl> get copyWith =>
      __$$GetStudentByIdImplCopyWithImpl<_$GetStudentByIdImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token, String query) getStudents,
    required TResult Function(int id, String token) getStudentById,
    required TResult Function(
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )
    addStudent,
    required TResult Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )
    updateStudent,
    required TResult Function(int id, String token) deleteStudent,
  }) {
    return getStudentById(id, token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token, String query)? getStudents,
    TResult? Function(int id, String token)? getStudentById,
    TResult? Function(
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    addStudent,
    TResult? Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    updateStudent,
    TResult? Function(int id, String token)? deleteStudent,
  }) {
    return getStudentById?.call(id, token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token, String query)? getStudents,
    TResult Function(int id, String token)? getStudentById,
    TResult Function(Map<String, dynamic> data, File? profilePic, String token)?
    addStudent,
    TResult Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    updateStudent,
    TResult Function(int id, String token)? deleteStudent,
    required TResult orElse(),
  }) {
    if (getStudentById != null) {
      return getStudentById(id, token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetStudents value) getStudents,
    required TResult Function(GetStudentById value) getStudentById,
    required TResult Function(AddStudent value) addStudent,
    required TResult Function(UpdateStudent value) updateStudent,
    required TResult Function(DeleteStudent value) deleteStudent,
  }) {
    return getStudentById(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetStudents value)? getStudents,
    TResult? Function(GetStudentById value)? getStudentById,
    TResult? Function(AddStudent value)? addStudent,
    TResult? Function(UpdateStudent value)? updateStudent,
    TResult? Function(DeleteStudent value)? deleteStudent,
  }) {
    return getStudentById?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetStudents value)? getStudents,
    TResult Function(GetStudentById value)? getStudentById,
    TResult Function(AddStudent value)? addStudent,
    TResult Function(UpdateStudent value)? updateStudent,
    TResult Function(DeleteStudent value)? deleteStudent,
    required TResult orElse(),
  }) {
    if (getStudentById != null) {
      return getStudentById(this);
    }
    return orElse();
  }
}

abstract class GetStudentById implements StudentsEvent {
  const factory GetStudentById({
    required final int id,
    required final String token,
  }) = _$GetStudentByIdImpl;

  int get id;
  @override
  String get token;

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetStudentByIdImplCopyWith<_$GetStudentByIdImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AddStudentImplCopyWith<$Res>
    implements $StudentsEventCopyWith<$Res> {
  factory _$$AddStudentImplCopyWith(
    _$AddStudentImpl value,
    $Res Function(_$AddStudentImpl) then,
  ) = __$$AddStudentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, dynamic> data, File? profilePic, String token});
}

/// @nodoc
class __$$AddStudentImplCopyWithImpl<$Res>
    extends _$StudentsEventCopyWithImpl<$Res, _$AddStudentImpl>
    implements _$$AddStudentImplCopyWith<$Res> {
  __$$AddStudentImplCopyWithImpl(
    _$AddStudentImpl _value,
    $Res Function(_$AddStudentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? profilePic = freezed,
    Object? token = null,
  }) {
    return _then(
      _$AddStudentImpl(
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        profilePic: freezed == profilePic
            ? _value.profilePic
            : profilePic // ignore: cast_nullable_to_non_nullable
                  as File?,
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$AddStudentImpl implements AddStudent {
  const _$AddStudentImpl({
    required final Map<String, dynamic> data,
    this.profilePic,
    required this.token,
  }) : _data = data;

  final Map<String, dynamic> _data;
  @override
  Map<String, dynamic> get data {
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_data);
  }

  @override
  final File? profilePic;
  @override
  final String token;

  @override
  String toString() {
    return 'StudentsEvent.addStudent(data: $data, profilePic: $profilePic, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddStudentImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.profilePic, profilePic) ||
                other.profilePic == profilePic) &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_data),
    profilePic,
    token,
  );

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddStudentImplCopyWith<_$AddStudentImpl> get copyWith =>
      __$$AddStudentImplCopyWithImpl<_$AddStudentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token, String query) getStudents,
    required TResult Function(int id, String token) getStudentById,
    required TResult Function(
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )
    addStudent,
    required TResult Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )
    updateStudent,
    required TResult Function(int id, String token) deleteStudent,
  }) {
    return addStudent(data, profilePic, token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token, String query)? getStudents,
    TResult? Function(int id, String token)? getStudentById,
    TResult? Function(
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    addStudent,
    TResult? Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    updateStudent,
    TResult? Function(int id, String token)? deleteStudent,
  }) {
    return addStudent?.call(data, profilePic, token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token, String query)? getStudents,
    TResult Function(int id, String token)? getStudentById,
    TResult Function(Map<String, dynamic> data, File? profilePic, String token)?
    addStudent,
    TResult Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    updateStudent,
    TResult Function(int id, String token)? deleteStudent,
    required TResult orElse(),
  }) {
    if (addStudent != null) {
      return addStudent(data, profilePic, token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetStudents value) getStudents,
    required TResult Function(GetStudentById value) getStudentById,
    required TResult Function(AddStudent value) addStudent,
    required TResult Function(UpdateStudent value) updateStudent,
    required TResult Function(DeleteStudent value) deleteStudent,
  }) {
    return addStudent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetStudents value)? getStudents,
    TResult? Function(GetStudentById value)? getStudentById,
    TResult? Function(AddStudent value)? addStudent,
    TResult? Function(UpdateStudent value)? updateStudent,
    TResult? Function(DeleteStudent value)? deleteStudent,
  }) {
    return addStudent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetStudents value)? getStudents,
    TResult Function(GetStudentById value)? getStudentById,
    TResult Function(AddStudent value)? addStudent,
    TResult Function(UpdateStudent value)? updateStudent,
    TResult Function(DeleteStudent value)? deleteStudent,
    required TResult orElse(),
  }) {
    if (addStudent != null) {
      return addStudent(this);
    }
    return orElse();
  }
}

abstract class AddStudent implements StudentsEvent {
  const factory AddStudent({
    required final Map<String, dynamic> data,
    final File? profilePic,
    required final String token,
  }) = _$AddStudentImpl;

  Map<String, dynamic> get data;
  File? get profilePic;
  @override
  String get token;

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddStudentImplCopyWith<_$AddStudentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateStudentImplCopyWith<$Res>
    implements $StudentsEventCopyWith<$Res> {
  factory _$$UpdateStudentImplCopyWith(
    _$UpdateStudentImpl value,
    $Res Function(_$UpdateStudentImpl) then,
  ) = __$$UpdateStudentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    Map<String, dynamic> data,
    File? profilePic,
    String token,
  });
}

/// @nodoc
class __$$UpdateStudentImplCopyWithImpl<$Res>
    extends _$StudentsEventCopyWithImpl<$Res, _$UpdateStudentImpl>
    implements _$$UpdateStudentImplCopyWith<$Res> {
  __$$UpdateStudentImplCopyWithImpl(
    _$UpdateStudentImpl _value,
    $Res Function(_$UpdateStudentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? data = null,
    Object? profilePic = freezed,
    Object? token = null,
  }) {
    return _then(
      _$UpdateStudentImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        profilePic: freezed == profilePic
            ? _value.profilePic
            : profilePic // ignore: cast_nullable_to_non_nullable
                  as File?,
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$UpdateStudentImpl implements UpdateStudent {
  const _$UpdateStudentImpl({
    required this.id,
    required final Map<String, dynamic> data,
    this.profilePic,
    required this.token,
  }) : _data = data;

  @override
  final int id;
  final Map<String, dynamic> _data;
  @override
  Map<String, dynamic> get data {
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_data);
  }

  @override
  final File? profilePic;
  @override
  final String token;

  @override
  String toString() {
    return 'StudentsEvent.updateStudent(id: $id, data: $data, profilePic: $profilePic, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateStudentImpl &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.profilePic, profilePic) ||
                other.profilePic == profilePic) &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    const DeepCollectionEquality().hash(_data),
    profilePic,
    token,
  );

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateStudentImplCopyWith<_$UpdateStudentImpl> get copyWith =>
      __$$UpdateStudentImplCopyWithImpl<_$UpdateStudentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token, String query) getStudents,
    required TResult Function(int id, String token) getStudentById,
    required TResult Function(
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )
    addStudent,
    required TResult Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )
    updateStudent,
    required TResult Function(int id, String token) deleteStudent,
  }) {
    return updateStudent(id, data, profilePic, token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token, String query)? getStudents,
    TResult? Function(int id, String token)? getStudentById,
    TResult? Function(
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    addStudent,
    TResult? Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    updateStudent,
    TResult? Function(int id, String token)? deleteStudent,
  }) {
    return updateStudent?.call(id, data, profilePic, token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token, String query)? getStudents,
    TResult Function(int id, String token)? getStudentById,
    TResult Function(Map<String, dynamic> data, File? profilePic, String token)?
    addStudent,
    TResult Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    updateStudent,
    TResult Function(int id, String token)? deleteStudent,
    required TResult orElse(),
  }) {
    if (updateStudent != null) {
      return updateStudent(id, data, profilePic, token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetStudents value) getStudents,
    required TResult Function(GetStudentById value) getStudentById,
    required TResult Function(AddStudent value) addStudent,
    required TResult Function(UpdateStudent value) updateStudent,
    required TResult Function(DeleteStudent value) deleteStudent,
  }) {
    return updateStudent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetStudents value)? getStudents,
    TResult? Function(GetStudentById value)? getStudentById,
    TResult? Function(AddStudent value)? addStudent,
    TResult? Function(UpdateStudent value)? updateStudent,
    TResult? Function(DeleteStudent value)? deleteStudent,
  }) {
    return updateStudent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetStudents value)? getStudents,
    TResult Function(GetStudentById value)? getStudentById,
    TResult Function(AddStudent value)? addStudent,
    TResult Function(UpdateStudent value)? updateStudent,
    TResult Function(DeleteStudent value)? deleteStudent,
    required TResult orElse(),
  }) {
    if (updateStudent != null) {
      return updateStudent(this);
    }
    return orElse();
  }
}

abstract class UpdateStudent implements StudentsEvent {
  const factory UpdateStudent({
    required final int id,
    required final Map<String, dynamic> data,
    final File? profilePic,
    required final String token,
  }) = _$UpdateStudentImpl;

  int get id;
  Map<String, dynamic> get data;
  File? get profilePic;
  @override
  String get token;

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateStudentImplCopyWith<_$UpdateStudentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeleteStudentImplCopyWith<$Res>
    implements $StudentsEventCopyWith<$Res> {
  factory _$$DeleteStudentImplCopyWith(
    _$DeleteStudentImpl value,
    $Res Function(_$DeleteStudentImpl) then,
  ) = __$$DeleteStudentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String token});
}

/// @nodoc
class __$$DeleteStudentImplCopyWithImpl<$Res>
    extends _$StudentsEventCopyWithImpl<$Res, _$DeleteStudentImpl>
    implements _$$DeleteStudentImplCopyWith<$Res> {
  __$$DeleteStudentImplCopyWithImpl(
    _$DeleteStudentImpl _value,
    $Res Function(_$DeleteStudentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? token = null}) {
    return _then(
      _$DeleteStudentImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$DeleteStudentImpl implements DeleteStudent {
  const _$DeleteStudentImpl({required this.id, required this.token});

  @override
  final int id;
  @override
  final String token;

  @override
  String toString() {
    return 'StudentsEvent.deleteStudent(id: $id, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeleteStudentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, token);

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeleteStudentImplCopyWith<_$DeleteStudentImpl> get copyWith =>
      __$$DeleteStudentImplCopyWithImpl<_$DeleteStudentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token, String query) getStudents,
    required TResult Function(int id, String token) getStudentById,
    required TResult Function(
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )
    addStudent,
    required TResult Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )
    updateStudent,
    required TResult Function(int id, String token) deleteStudent,
  }) {
    return deleteStudent(id, token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token, String query)? getStudents,
    TResult? Function(int id, String token)? getStudentById,
    TResult? Function(
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    addStudent,
    TResult? Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    updateStudent,
    TResult? Function(int id, String token)? deleteStudent,
  }) {
    return deleteStudent?.call(id, token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token, String query)? getStudents,
    TResult Function(int id, String token)? getStudentById,
    TResult Function(Map<String, dynamic> data, File? profilePic, String token)?
    addStudent,
    TResult Function(
      int id,
      Map<String, dynamic> data,
      File? profilePic,
      String token,
    )?
    updateStudent,
    TResult Function(int id, String token)? deleteStudent,
    required TResult orElse(),
  }) {
    if (deleteStudent != null) {
      return deleteStudent(id, token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetStudents value) getStudents,
    required TResult Function(GetStudentById value) getStudentById,
    required TResult Function(AddStudent value) addStudent,
    required TResult Function(UpdateStudent value) updateStudent,
    required TResult Function(DeleteStudent value) deleteStudent,
  }) {
    return deleteStudent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetStudents value)? getStudents,
    TResult? Function(GetStudentById value)? getStudentById,
    TResult? Function(AddStudent value)? addStudent,
    TResult? Function(UpdateStudent value)? updateStudent,
    TResult? Function(DeleteStudent value)? deleteStudent,
  }) {
    return deleteStudent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetStudents value)? getStudents,
    TResult Function(GetStudentById value)? getStudentById,
    TResult Function(AddStudent value)? addStudent,
    TResult Function(UpdateStudent value)? updateStudent,
    TResult Function(DeleteStudent value)? deleteStudent,
    required TResult orElse(),
  }) {
    if (deleteStudent != null) {
      return deleteStudent(this);
    }
    return orElse();
  }
}

abstract class DeleteStudent implements StudentsEvent {
  const factory DeleteStudent({
    required final int id,
    required final String token,
  }) = _$DeleteStudentImpl;

  int get id;
  @override
  String get token;

  /// Create a copy of StudentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeleteStudentImplCopyWith<_$DeleteStudentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
