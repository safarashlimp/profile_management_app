import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:profile_management_app/features/list_all_student_profile/data/data_sources/students_data_sources.dart';
import 'package:profile_management_app/features/list_all_student_profile/data/repository/students_repository_impl.dart';
import 'package:profile_management_app/features/list_all_student_profile/domain/repository/students_repository.dart';
import 'package:profile_management_app/features/login_in/data/data_source/login_data_source.dart';
import 'package:profile_management_app/features/login_in/data/repository_impl/login_repository_impl.dart';
import 'package:profile_management_app/features/login_in/domain/repository/login_repository.dart';
import 'package:profile_management_app/features/my_profile/data/data_sources/profile_data_sources.dart';
import 'package:profile_management_app/features/my_profile/data/repository_impl/profile_%20repository_impl.dart';
import 'package:profile_management_app/features/my_profile/domain/repository/profile_repository.dart';
import 'package:profile_management_app/features/sign_up/data/data_source/sign_up_data_source.dart';
import 'package:profile_management_app/features/sign_up/data/repository/sign_up_repository_ipml.dart';
import 'package:profile_management_app/features/sign_up/domain/repository/sign_up_repository.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  //register
  final registerDataSource = SignUpDataSourceImpl(dio: Dio());
  getIt.registerSingleton<SignUpDataSource>(registerDataSource);
  final registerRepository = SignUpRepositoryImpl(
    signUpDataSource: registerDataSource,
  );
  getIt.registerSingleton<SignUpRepository>(registerRepository);

  // login
  final loginDataSource = LoginRemoteDataSourceImpl(dio: Dio());
  getIt.registerSingleton<LoginRemoteDataSource>(loginDataSource);

  final loginRepository = LoginRepositoryImpl(
    remoteDataSource: loginDataSource,
  );
  getIt.registerSingleton<LoginRepository>(loginRepository);

  //admin profile
  final profileDataSource = ProfileDataSourceImpl(dio: Dio());
  getIt.registerSingleton<ProfileDataSource>(profileDataSource);

  final profileRepository = ProfileRepositoryImpl(
    dataSource: profileDataSource,
  );
  getIt.registerSingleton<ProfileRepository>(profileRepository);

  // students

  final studentsDataSource = StudentsDataSourceImpl(dio: Dio());
  getIt.registerSingleton<StudentsDataSource>(studentsDataSource);

  final studentsRepository = StudentsRepositoryImpl(
    dataSource: studentsDataSource,
  );
  getIt.registerSingleton<StudentsRepository>(studentsRepository);
}
