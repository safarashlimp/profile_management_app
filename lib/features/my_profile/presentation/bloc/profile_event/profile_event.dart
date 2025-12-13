import 'dart:io';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'profile_event.freezed.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.getProfile({required String token}) =
      GetProfileEvent;

  const factory ProfileEvent.addProfile({
    required Map<String, dynamic> data,
    File? photo,
    required String token,
  }) = AddProfileEvent;

  const factory ProfileEvent.updateProfile({
    required int id,
    required Map<String, dynamic> data,
    File? photo,
    required String token,
  }) = UpdateProfileEvent;
}
