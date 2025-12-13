import 'package:freezed_annotation/freezed_annotation.dart';
part 'sign_up_event.freezed.dart';

@freezed
class SignUpEvent with _$SignUpEvent {
  const factory SignUpEvent.fetchSignUp({
    required String fullname,
    required String email,
    required String password,
    required String phone,
  }) = _FetchSignUp;
}
