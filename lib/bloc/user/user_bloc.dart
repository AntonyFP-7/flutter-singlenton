import 'package:bloc/bloc.dart';
import 'package:estados/models/user.dart';
import 'package:meta/meta.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(const UserInitialSate()) {
    on<ActivateUser>((event, emit) => emit(UserSetState(event.user)));
    on<ChangeUserAge>((event, emit) {
      if (state.existUser) {
        final updatedUser = state.user!.copyWith(edad: event.age);
        emit(UserSetState(updatedUser));
      }
    });
    on<AddUserProfession>((event, emit) {
      if (state.existUser) {
        final int length = state.user!.profesiones.length;
        final updatedProfessions = [
          ...state.user!.profesiones,
          'Nueva Profesion $length',
        ];
        final updatedUser = state.user!.copyWith(
          profesiones: updatedProfessions,
        );
        emit(UserSetState(updatedUser));
      }
    });
    on<DeleteUser>((event, emit) {
      emit(const UserInitialSate());
    });
  }
}
