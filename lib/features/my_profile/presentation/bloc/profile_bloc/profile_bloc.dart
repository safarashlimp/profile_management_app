
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:profile_management_app/core/utils/error/failure.dart';
import 'package:profile_management_app/features/my_profile/domain/repository/profile_repository.dart';
import 'package:profile_management_app/features/my_profile/presentation/bloc/profile_event/profile_event.dart';
import 'package:profile_management_app/features/my_profile/presentation/bloc/profile_state/profile_state.dart';


class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository repository;

  ProfileBloc({required this.repository})
      : super(const ProfileState.initial()) {
    on<ProfileEvent>(_onEvent);
  }

  Future<void> _onEvent(
      ProfileEvent event, Emitter<ProfileState> emit) async {
    await event.map(
      getProfile: (e) async {
        emit(const ProfileState.loading());

        final result = await repository.getProfile(e.token);

        result.fold(
          (failure) =>
              emit(ProfileState.error(failure: UnknownFailure('Unable to fetch profile'))),
          (profile) => emit(ProfileState.loaded(profile: profile)),
        );
      },

      addProfile: (e) async {
        emit(const ProfileState.loading());

        final result = await repository.addProfile(
          e.data,
          e.photo,
          e.token,
        );

        result.fold(
          (failure) =>
              emit(ProfileState.error(failure: UnknownFailure('Unable to add profile'))),
          (profile) => emit(ProfileState.loaded(profile:profile)),
        );
      },

      updateProfile: (e) async {
        emit(const ProfileState.loading());

        final result = await repository.updateProfile(
          e.id,
          e.data,
           e.photo,
           e.token,
        );

        result.fold(
          (failure) =>
              emit(ProfileState.error(failure: UnknownFailure('Unable to update profile'))),
          (profile) => emit(ProfileState.loaded(profile: profile)),
        );
      },
    );
  }
}
