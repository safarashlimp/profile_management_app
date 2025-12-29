import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile_management_app/core/utils/error/failure.dart';
import 'package:profile_management_app/features/login_in/domain/entities/login_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';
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
          email: e.email,
          password: e.password,
        );

        // Capture success synchronously, then perform async work and emit
        LoginEntity? successEntity;
        result.fold(
          (failure) => emit(LoginState.error(failure: failure as Failure)),
          (loginEntity) => successEntity = loginEntity,
        );

        if (successEntity != null) {
          try {
            final prefs = await SharedPreferences.getInstance();
            final token = successEntity!.data.token.trim();
            print('LoginBloc: received token length=${token.length} token="$token"');
            await prefs.setString('auth_token', token);
            print('LoginBloc: token saved to SharedPreferences');
          } catch (e) {
            print('LoginBloc: error saving token: $e');
          }
          print('LoginBloc: emitting Loaded state');
          emit(const LoginState.loaded());
        }
      },
    );
  }
}
