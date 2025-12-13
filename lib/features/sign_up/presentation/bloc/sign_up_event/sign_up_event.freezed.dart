// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$SignUpEvent {
  String get fullname => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String fullname,
      String email,
      String password,
      String phone,
    )
    fetchSignUp,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String fullname,
      String email,
      String password,
      String phone,
    )?
    fetchSignUp,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String fullname,
      String email,
      String password,
      String phone,
    )?
    fetchSignUp,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchSignUp value) fetchSignUp,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchSignUp value)? fetchSignUp,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchSignUp value)? fetchSignUp,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SignUpEventCopyWith<SignUpEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SignUpEventCopyWith<$Res> {
  factory $SignUpEventCopyWith(
    SignUpEvent value,
    $Res Function(SignUpEvent) then,
  ) = _$SignUpEventCopyWithImpl<$Res, SignUpEvent>;
  @useResult
  $Res call({String fullname, String email, String password, String phone});
}

/// @nodoc
class _$SignUpEventCopyWithImpl<$Res, $Val extends SignUpEvent>
    implements $SignUpEventCopyWith<$Res> {
  _$SignUpEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullname = null,
    Object? email = null,
    Object? password = null,
    Object? phone = null,
  }) {
    return _then(
      _value.copyWith(
            fullname: null == fullname
                ? _value.fullname
                : fullname // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            password: null == password
                ? _value.password
                : password // ignore: cast_nullable_to_non_nullable
                      as String,
            phone: null == phone
                ? _value.phone
                : phone // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FetchSignUpImplCopyWith<$Res>
    implements $SignUpEventCopyWith<$Res> {
  factory _$$FetchSignUpImplCopyWith(
    _$FetchSignUpImpl value,
    $Res Function(_$FetchSignUpImpl) then,
  ) = __$$FetchSignUpImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String fullname, String email, String password, String phone});
}

/// @nodoc
class __$$FetchSignUpImplCopyWithImpl<$Res>
    extends _$SignUpEventCopyWithImpl<$Res, _$FetchSignUpImpl>
    implements _$$FetchSignUpImplCopyWith<$Res> {
  __$$FetchSignUpImplCopyWithImpl(
    _$FetchSignUpImpl _value,
    $Res Function(_$FetchSignUpImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullname = null,
    Object? email = null,
    Object? password = null,
    Object? phone = null,
  }) {
    return _then(
      _$FetchSignUpImpl(
        fullname: null == fullname
            ? _value.fullname
            : fullname // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        password: null == password
            ? _value.password
            : password // ignore: cast_nullable_to_non_nullable
                  as String,
        phone: null == phone
            ? _value.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$FetchSignUpImpl implements _FetchSignUp {
  const _$FetchSignUpImpl({
    required this.fullname,
    required this.email,
    required this.password,
    required this.phone,
  });

  @override
  final String fullname;
  @override
  final String email;
  @override
  final String password;
  @override
  final String phone;

  @override
  String toString() {
    return 'SignUpEvent.fetchSignUp(fullname: $fullname, email: $email, password: $password, phone: $phone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchSignUpImpl &&
            (identical(other.fullname, fullname) ||
                other.fullname == fullname) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.phone, phone) || other.phone == phone));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, fullname, email, password, phone);

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchSignUpImplCopyWith<_$FetchSignUpImpl> get copyWith =>
      __$$FetchSignUpImplCopyWithImpl<_$FetchSignUpImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String fullname,
      String email,
      String password,
      String phone,
    )
    fetchSignUp,
  }) {
    return fetchSignUp(fullname, email, password, phone);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String fullname,
      String email,
      String password,
      String phone,
    )?
    fetchSignUp,
  }) {
    return fetchSignUp?.call(fullname, email, password, phone);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String fullname,
      String email,
      String password,
      String phone,
    )?
    fetchSignUp,
    required TResult orElse(),
  }) {
    if (fetchSignUp != null) {
      return fetchSignUp(fullname, email, password, phone);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchSignUp value) fetchSignUp,
  }) {
    return fetchSignUp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchSignUp value)? fetchSignUp,
  }) {
    return fetchSignUp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchSignUp value)? fetchSignUp,
    required TResult orElse(),
  }) {
    if (fetchSignUp != null) {
      return fetchSignUp(this);
    }
    return orElse();
  }
}

abstract class _FetchSignUp implements SignUpEvent {
  const factory _FetchSignUp({
    required final String fullname,
    required final String email,
    required final String password,
    required final String phone,
  }) = _$FetchSignUpImpl;

  @override
  String get fullname;
  @override
  String get email;
  @override
  String get password;
  @override
  String get phone;

  /// Create a copy of SignUpEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FetchSignUpImplCopyWith<_$FetchSignUpImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
