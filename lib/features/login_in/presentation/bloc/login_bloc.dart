import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile_management_app/core/utils/error/failure.dart';
import 'package:profile_management_app/features/login_in/domain/repository/login_repository.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository repository;

  LoginBloc({required this.repository}) : super(const LoginState.initial()) {
    on<LoginEvent>(_onEvent);
  }

  Future<void> _onEvent(LoginEvent event, Emitter<LoginState> emit) async {
    await event.map(
      fetchLogin: (e) async {
        emit(const LoginState.loading());

        final result = await repository.login(
          email : e.email,
          password: e.password,
        );

       result.fold(
  (errorMessage) => emit(LoginState.error(failure: UnknownFailure('please login'))),
  (_) => emit(const LoginState.loaded()),
);  }
    );
  }
}
