import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile_management_app/core/utils/error/failure.dart';
part 'students_state.freezed.dart';
@freezed 
class  StudentsState with _$StudentsState{
   const factory StudentsState.initial() = Initial;
  const factory StudentsState.loading()=loading;
  const factory StudentsState.error({required Failure failure})=Error;
  const factory StudentsState.loaded() = Loaded;
} 