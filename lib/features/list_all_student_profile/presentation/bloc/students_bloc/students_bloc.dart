import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile_management_app/core/utils/error/failure.dart';
import 'package:profile_management_app/features/list_all_student_profile/domain/repository/students_repository.dart';
import 'package:profile_management_app/features/list_all_student_profile/presentation/bloc/students_event/students_event.dart';
import 'package:profile_management_app/features/list_all_student_profile/presentation/bloc/students_state/students_state.dart';

class StudentsBloc extends Bloc<StudentsEvent, StudentsState> {
  final StudentsRepository repository;

  StudentsBloc({required this.repository})
    : super(const StudentsState.initial()) {
    on<StudentsEvent>(_onEvent);
  }

  Future<void> _onEvent(
    StudentsEvent event,
    Emitter<StudentsState> emit,
  ) async {
    await event.map(
      deleteStudent: (e) async {
        emit(const StudentsState.loading());
        final result = await repository.deleteStudent(e.id, e.token);
        result.fold(
          (failure) => emit(
            StudentsState.error(
              failure: UnknownFailure("Unable to fetch students"),
            ),
          ),
          (students) => emit(const StudentsState.loaded()),
        );
      },
      getStudentById: (e) async {
        emit(const StudentsState.loading());
        final result = await repository.getStudentById(e.id, e.token);
        result.fold(
          (failure) => emit(
            StudentsState.error(
              failure: UnknownFailure("Unable to fetch students"),
            ),
          ),
          (students) => emit(const StudentsState.loaded()),
        );
      },

      // --------------------------
      // Get All Students
      // --------------------------
      getStudents: (e) async {
        emit(const StudentsState.loading());

        final result = await repository.getStudents(e.token);

        result.fold(
          (failure) => emit(
            StudentsState.error(
              failure: UnknownFailure("Unable to fetch students"),
            ),
          ),
          (students) => emit(const StudentsState.loaded()),
        );
      },

      // --------------------------
      // Add Student
      // --------------------------
      addStudent: (e) async {
        emit(const StudentsState.loading());

        final result = await repository.addStudent(
          e.data,
          e.profilePic,
          e.token,
        );

        result.fold(
          (failure) => emit(
            StudentsState.error(
              failure: UnknownFailure("Unable to add student"),
            ),
          ),
          (_) => emit(const StudentsState.loaded()),
        );
      },

      // --------------------------
      // Update Student
      // --------------------------
      updateStudent: (e) async {
        emit(const StudentsState.loading());

        final result = await repository.updateStudent(
          e.id,
          e.data,
          e.profilePic,
          e.token,
        );

        result.fold(
          (failure) => emit(
            StudentsState.error(
              failure: UnknownFailure("Unable to update student"),
            ),
          ),
          (_) => emit(const StudentsState.loaded()),
        );
      },
    );
  }
}
