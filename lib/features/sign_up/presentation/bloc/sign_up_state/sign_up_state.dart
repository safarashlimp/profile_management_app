
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile_management_app/core/utils/error/failure.dart';
part 'sign_up_state.freezed.dart';


@freezed 
class  SignUpState with _$SignUpState{
   const factory SignUpState.initial() = Initial;
  const factory SignUpState.loading()=loading;
  const factory SignUpState.error({required Failure failure})=Error;
  const factory SignUpState.loaded() = Loaded;
} 