import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile_management_app/core/utils/error/failure.dart';
import 'package:profile_management_app/features/sign_up/domain/repository/sign_up_repository.dart';
import 'package:profile_management_app/features/sign_up/presentation/bloc/sign_up_event/sign_up_event.dart';
import 'package:profile_management_app/features/sign_up/presentation/bloc/sign_up_state/sign_up_state.dart';


class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  final SignUpRepository repository;

SignUpBloc({required this.repository}) : super(const SignUpState.initial()) {
    on<SignUpEvent>(_onEvent);
  }

  Future<void> _onEvent(SignUpEvent event, Emitter<SignUpState> emit) async {
    await event.map(
      fetchSignUp: (e) async {
        emit(const SignUpState.loading());

        final result = await repository.signup(
          fullname: e.fullname,
          email : e.email,
          password: e.password,
          phone: e.phone
        );

       result.fold(
  (errorMessage) => emit(SignUpState.error(failure: UnknownFailure('please SignUp'))),
  (_) => emit(const SignUpState.loaded()),
);  }
    );
  }
}
