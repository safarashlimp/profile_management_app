import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile_management_app/core/service_locator/service_locator.dart';
import 'package:profile_management_app/features/list_all_student_profile/domain/repository/students_repository.dart';
import 'package:profile_management_app/features/list_all_student_profile/presentation/bloc/students_bloc/students_bloc.dart';
import 'package:profile_management_app/features/login_in/domain/repository/login_repository.dart';
import 'package:profile_management_app/features/login_in/presentation/bloc/login_bloc.dart';
import 'package:profile_management_app/features/my_profile/domain/repository/profile_repository.dart';
import 'package:profile_management_app/features/my_profile/presentation/bloc/profile_bloc/profile_bloc.dart';
import 'package:profile_management_app/features/sign_up/domain/repository/sign_up_repository.dart';
import 'package:profile_management_app/features/sign_up/presentation/bloc/sign_up_bloc/sign_up_bloc.dart';
import 'package:profile_management_app/features/sign_up/presentation/view/splash_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              SignUpBloc(repository: getIt<SignUpRepository>()),
        ),
        BlocProvider(
          create: (context) => LoginBloc(repository: getIt<LoginRepository>()),
        ),
        BlocProvider(
          create: (context) =>
              ProfileBloc(repository: getIt<ProfileRepository>()),
        ),
        BlocProvider(
          create: (context) =>
              StudentsBloc(repository: getIt<StudentsRepository>()),
        ),
      ],
      child: MaterialApp(home: const SplashScreen()),
    );
  }
}
