
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile_management_app/core/utils/error/failure.dart';
part 'login_state.freezed.dart';

@freezed 
class  LoginState with _$LoginState{
   const factory LoginState.initial() = Initial;
  const factory LoginState.loading()=loading;
  const factory LoginState.error({required Failure failure})=Error;
  const factory LoginState.loaded() = Loaded;
} 