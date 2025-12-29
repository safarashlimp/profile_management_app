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
      // --------------------------
      // Get All Students
      // --------------------------
      getStudents: (e) async {
       // emit(StudentsState.loading());

        final result = await repository.getStudents(
          e.token,
          query: e.query,
        );

        result.fold(
          (error) => emit(
            StudentsState.error(
              failure: UnknownFailure(error),
            ),
          ),
          (students) => emit(
            StudentsState.loaded(students: students),
          ),
        );
      },

      // --------------------------
      // Get Student By ID
      // --------------------------
      getStudentById: (e) async {
       // emit(const StudentsState.loading());

        final result =
            await repository.getStudentById(e.id, e.token);

        result.fold(
          (error) => emit(
            StudentsState.error(
              failure: UnknownFailure(error),
            ),
          ),
          (student) => emit(
            StudentsState.loaded(students: [student]),
          ),
        );
      },

      // --------------------------
      // Add Student
      // --------------------------
      addStudent: (e) async {
        //emit(const StudentsState.loading());

        final result = await repository.addStudent(
          e.data,
          e.profilePic,
          e.token,
        );

        result.fold(
          (error) => emit(
            StudentsState.error(
              failure: UnknownFailure(error),
            ),
          ),
          (_) async {
            final refreshed =
                await repository.getStudents(e.token);

            refreshed.fold(
              (error) => emit(
                StudentsState.error(
                  failure: UnknownFailure(error),
                ),
              ),
              (students) => emit(
                StudentsState.loaded(students: students),
              ),
            );
          },
        );
      },

      // --------------------------
      // Update Student
      // --------------------------
      updateStudent: (e) async {
      //  emit(const StudentsState.loading());

        final result = await repository.updateStudent(
          e.id,
          e.data,
          e.profilePic,
          e.token,
        );

        result.fold(
          (error) => emit(
            StudentsState.error(
              failure: UnknownFailure(error),
            ),
          ),
          (_) async {
            final refreshed =
                await repository.getStudents(e.token);

            refreshed.fold(
              (error) => emit(
                StudentsState.error(
                  failure: UnknownFailure(error),
                ),
              ),
              (students) => emit(
                StudentsState.loaded(students: students),
              ),
            );
          },
        );
      },

      // --------------------------
      // Delete Student
      // --------------------------
      deleteStudent: (e) async {
      //  emit(const StudentsState.loading());

        final result =
            await repository.deleteStudent(e.id, e.token);

        result.fold(
          (error) => emit(
            StudentsState.error(
              failure: UnknownFailure(error),
            ),
          ),
          (_) async {
            final refreshed =
                await repository.getStudents(e.token);

            refreshed.fold(
              (error) => emit(
                StudentsState.error(
                  failure: UnknownFailure(error),
                ),
              ),
              (students) => emit(
                StudentsState.loaded(students: students),
              ),
            );
          },
        );
      },
    );
  }
}
