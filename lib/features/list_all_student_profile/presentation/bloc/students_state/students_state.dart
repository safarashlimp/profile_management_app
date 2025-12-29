import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile_management_app/core/utils/error/failure.dart';
import 'package:profile_management_app/features/list_all_student_profile/domain/entities/students_entity.dart';
part 'students_state.freezed.dart';
@freezed 
class  StudentsState with _$StudentsState{
   const factory StudentsState.initial() = Initial;
  const factory StudentsState.loading(List<StudentsEntity> students)=loading;
  const factory StudentsState.error({required Failure failure})=Error;
  const factory StudentsState.loaded({required List<StudentsEntity> students}) = Loaded;
} 