// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ProfileEvent {
  String get token => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) getProfile,
    required TResult Function(
      Map<String, dynamic> data,
      File? photo,
      String token,
    )
    addProfile,
    required TResult Function(
      int id,
      Map<String, dynamic> data,
      File? photo,
      String token,
    )
    updateProfile,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? getProfile,
    TResult? Function(Map<String, dynamic> data, File? photo, String token)?
    addProfile,
    TResult? Function(
      int id,
      Map<String, dynamic> data,
      File? photo,
      String token,
    )?
    updateProfile,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? getProfile,
    TResult Function(Map<String, dynamic> data, File? photo, String token)?
    addProfile,
    TResult Function(
      int id,
      Map<String, dynamic> data,
      File? photo,
      String token,
    )?
    updateProfile,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetProfileEvent value) getProfile,
    required TResult Function(AddProfileEvent value) addProfile,
    required TResult Function(UpdateProfileEvent value) updateProfile,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetProfileEvent value)? getProfile,
    TResult? Function(AddProfileEvent value)? addProfile,
    TResult? Function(UpdateProfileEvent value)? updateProfile,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetProfileEvent value)? getProfile,
    TResult Function(AddProfileEvent value)? addProfile,
    TResult Function(UpdateProfileEvent value)? updateProfile,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProfileEventCopyWith<ProfileEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileEventCopyWith<$Res> {
  factory $ProfileEventCopyWith(
    ProfileEvent value,
    $Res Function(ProfileEvent) then,
  ) = _$ProfileEventCopyWithImpl<$Res, ProfileEvent>;
  @useResult
  $Res call({String token});
}

/// @nodoc
class _$ProfileEventCopyWithImpl<$Res, $Val extends ProfileEvent>
    implements $ProfileEventCopyWith<$Res> {
  _$ProfileEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProfileEvent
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
abstract class _$$GetProfileEventImplCopyWith<$Res>
    implements $ProfileEventCopyWith<$Res> {
  factory _$$GetProfileEventImplCopyWith(
    _$GetProfileEventImpl value,
    $Res Function(_$GetProfileEventImpl) then,
  ) = __$$GetProfileEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String token});
}

/// @nodoc
class __$$GetProfileEventImplCopyWithImpl<$Res>
    extends _$ProfileEventCopyWithImpl<$Res, _$GetProfileEventImpl>
    implements _$$GetProfileEventImplCopyWith<$Res> {
  __$$GetProfileEventImplCopyWithImpl(
    _$GetProfileEventImpl _value,
    $Res Function(_$GetProfileEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? token = null}) {
    return _then(
      _$GetProfileEventImpl(
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$GetProfileEventImpl implements GetProfileEvent {
  const _$GetProfileEventImpl({required this.token});

  @override
  final String token;

  @override
  String toString() {
    return 'ProfileEvent.getProfile(token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetProfileEventImpl &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(runtimeType, token);

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetProfileEventImplCopyWith<_$GetProfileEventImpl> get copyWith =>
      __$$GetProfileEventImplCopyWithImpl<_$GetProfileEventImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) getProfile,
    required TResult Function(
      Map<String, dynamic> data,
      File? photo,
      String token,
    )
    addProfile,
    required TResult Function(
      int id,
      Map<String, dynamic> data,
      File? photo,
      String token,
    )
    updateProfile,
  }) {
    return getProfile(token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? getProfile,
    TResult? Function(Map<String, dynamic> data, File? photo, String token)?
    addProfile,
    TResult? Function(
      int id,
      Map<String, dynamic> data,
      File? photo,
      String token,
    )?
    updateProfile,
  }) {
    return getProfile?.call(token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? getProfile,
    TResult Function(Map<String, dynamic> data, File? photo, String token)?
    addProfile,
    TResult Function(
      int id,
      Map<String, dynamic> data,
      File? photo,
      String token,
    )?
    updateProfile,
    required TResult orElse(),
  }) {
    if (getProfile != null) {
      return getProfile(token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetProfileEvent value) getProfile,
    required TResult Function(AddProfileEvent value) addProfile,
    required TResult Function(UpdateProfileEvent value) updateProfile,
  }) {
    return getProfile(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetProfileEvent value)? getProfile,
    TResult? Function(AddProfileEvent value)? addProfile,
    TResult? Function(UpdateProfileEvent value)? updateProfile,
  }) {
    return getProfile?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetProfileEvent value)? getProfile,
    TResult Function(AddProfileEvent value)? addProfile,
    TResult Function(UpdateProfileEvent value)? updateProfile,
    required TResult orElse(),
  }) {
    if (getProfile != null) {
      return getProfile(this);
    }
    return orElse();
  }
}

abstract class GetProfileEvent implements ProfileEvent {
  const factory GetProfileEvent({required final String token}) =
      _$GetProfileEventImpl;

  @override
  String get token;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetProfileEventImplCopyWith<_$GetProfileEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AddProfileEventImplCopyWith<$Res>
    implements $ProfileEventCopyWith<$Res> {
  factory _$$AddProfileEventImplCopyWith(
    _$AddProfileEventImpl value,
    $Res Function(_$AddProfileEventImpl) then,
  ) = __$$AddProfileEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, dynamic> data, File? photo, String token});
}

/// @nodoc
class __$$AddProfileEventImplCopyWithImpl<$Res>
    extends _$ProfileEventCopyWithImpl<$Res, _$AddProfileEventImpl>
    implements _$$AddProfileEventImplCopyWith<$Res> {
  __$$AddProfileEventImplCopyWithImpl(
    _$AddProfileEventImpl _value,
    $Res Function(_$AddProfileEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? photo = freezed,
    Object? token = null,
  }) {
    return _then(
      _$AddProfileEventImpl(
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        photo: freezed == photo
            ? _value.photo
            : photo // ignore: cast_nullable_to_non_nullable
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

class _$AddProfileEventImpl implements AddProfileEvent {
  const _$AddProfileEventImpl({
    required final Map<String, dynamic> data,
    this.photo,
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
  final File? photo;
  @override
  final String token;

  @override
  String toString() {
    return 'ProfileEvent.addProfile(data: $data, photo: $photo, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddProfileEventImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.photo, photo) || other.photo == photo) &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_data),
    photo,
    token,
  );

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddProfileEventImplCopyWith<_$AddProfileEventImpl> get copyWith =>
      __$$AddProfileEventImplCopyWithImpl<_$AddProfileEventImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) getProfile,
    required TResult Function(
      Map<String, dynamic> data,
      File? photo,
      String token,
    )
    addProfile,
    required TResult Function(
      int id,
      Map<String, dynamic> data,
      File? photo,
      String token,
    )
    updateProfile,
  }) {
    return addProfile(data, photo, token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? getProfile,
    TResult? Function(Map<String, dynamic> data, File? photo, String token)?
    addProfile,
    TResult? Function(
      int id,
      Map<String, dynamic> data,
      File? photo,
      String token,
    )?
    updateProfile,
  }) {
    return addProfile?.call(data, photo, token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? getProfile,
    TResult Function(Map<String, dynamic> data, File? photo, String token)?
    addProfile,
    TResult Function(
      int id,
      Map<String, dynamic> data,
      File? photo,
      String token,
    )?
    updateProfile,
    required TResult orElse(),
  }) {
    if (addProfile != null) {
      return addProfile(data, photo, token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetProfileEvent value) getProfile,
    required TResult Function(AddProfileEvent value) addProfile,
    required TResult Function(UpdateProfileEvent value) updateProfile,
  }) {
    return addProfile(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetProfileEvent value)? getProfile,
    TResult? Function(AddProfileEvent value)? addProfile,
    TResult? Function(UpdateProfileEvent value)? updateProfile,
  }) {
    return addProfile?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetProfileEvent value)? getProfile,
    TResult Function(AddProfileEvent value)? addProfile,
    TResult Function(UpdateProfileEvent value)? updateProfile,
    required TResult orElse(),
  }) {
    if (addProfile != null) {
      return addProfile(this);
    }
    return orElse();
  }
}

abstract class AddProfileEvent implements ProfileEvent {
  const factory AddProfileEvent({
    required final Map<String, dynamic> data,
    final File? photo,
    required final String token,
  }) = _$AddProfileEventImpl;

  Map<String, dynamic> get data;
  File? get photo;
  @override
  String get token;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddProfileEventImplCopyWith<_$AddProfileEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateProfileEventImplCopyWith<$Res>
    implements $ProfileEventCopyWith<$Res> {
  factory _$$UpdateProfileEventImplCopyWith(
    _$UpdateProfileEventImpl value,
    $Res Function(_$UpdateProfileEventImpl) then,
  ) = __$$UpdateProfileEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, Map<String, dynamic> data, File? photo, String token});
}

/// @nodoc
class __$$UpdateProfileEventImplCopyWithImpl<$Res>
    extends _$ProfileEventCopyWithImpl<$Res, _$UpdateProfileEventImpl>
    implements _$$UpdateProfileEventImplCopyWith<$Res> {
  __$$UpdateProfileEventImplCopyWithImpl(
    _$UpdateProfileEventImpl _value,
    $Res Function(_$UpdateProfileEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? data = null,
    Object? photo = freezed,
    Object? token = null,
  }) {
    return _then(
      _$UpdateProfileEventImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        photo: freezed == photo
            ? _value.photo
            : photo // ignore: cast_nullable_to_non_nullable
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

class _$UpdateProfileEventImpl implements UpdateProfileEvent {
  const _$UpdateProfileEventImpl({
    required this.id,
    required final Map<String, dynamic> data,
    this.photo,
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
  final File? photo;
  @override
  final String token;

  @override
  String toString() {
    return 'ProfileEvent.updateProfile(id: $id, data: $data, photo: $photo, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateProfileEventImpl &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.photo, photo) || other.photo == photo) &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    const DeepCollectionEquality().hash(_data),
    photo,
    token,
  );

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateProfileEventImplCopyWith<_$UpdateProfileEventImpl> get copyWith =>
      __$$UpdateProfileEventImplCopyWithImpl<_$UpdateProfileEventImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String token) getProfile,
    required TResult Function(
      Map<String, dynamic> data,
      File? photo,
      String token,
    )
    addProfile,
    required TResult Function(
      int id,
      Map<String, dynamic> data,
      File? photo,
      String token,
    )
    updateProfile,
  }) {
    return updateProfile(id, data, photo, token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String token)? getProfile,
    TResult? Function(Map<String, dynamic> data, File? photo, String token)?
    addProfile,
    TResult? Function(
      int id,
      Map<String, dynamic> data,
      File? photo,
      String token,
    )?
    updateProfile,
  }) {
    return updateProfile?.call(id, data, photo, token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String token)? getProfile,
    TResult Function(Map<String, dynamic> data, File? photo, String token)?
    addProfile,
    TResult Function(
      int id,
      Map<String, dynamic> data,
      File? photo,
      String token,
    )?
    updateProfile,
    required TResult orElse(),
  }) {
    if (updateProfile != null) {
      return updateProfile(id, data, photo, token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetProfileEvent value) getProfile,
    required TResult Function(AddProfileEvent value) addProfile,
    required TResult Function(UpdateProfileEvent value) updateProfile,
  }) {
    return updateProfile(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetProfileEvent value)? getProfile,
    TResult? Function(AddProfileEvent value)? addProfile,
    TResult? Function(UpdateProfileEvent value)? updateProfile,
  }) {
    return updateProfile?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetProfileEvent value)? getProfile,
    TResult Function(AddProfileEvent value)? addProfile,
    TResult Function(UpdateProfileEvent value)? updateProfile,
    required TResult orElse(),
  }) {
    if (updateProfile != null) {
      return updateProfile(this);
    }
    return orElse();
  }
}

abstract class UpdateProfileEvent implements ProfileEvent {
  const factory UpdateProfileEvent({
    required final int id,
    required final Map<String, dynamic> data,
    final File? photo,
    required final String token,
  }) = _$UpdateProfileEventImpl;

  int get id;
  Map<String, dynamic> get data;
  File? get photo;
  @override
  String get token;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateProfileEventImplCopyWith<_$UpdateProfileEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
