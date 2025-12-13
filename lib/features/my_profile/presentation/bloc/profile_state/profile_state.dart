import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile_management_app/core/utils/error/failure.dart';
import 'package:profile_management_app/features/my_profile/domain/entities/profile_entity.dart';
part 'profile_state.freezed.dart';

@freezed 
class  ProfileState with _$ProfileState{
   const factory ProfileState.initial() = Initial;
  const factory ProfileState.loading()=loading;
  const factory ProfileState.error({required Failure failure})=Error;
  const factory ProfileState.loaded({ProfileEntity ? profile}) = Loaded;
} 