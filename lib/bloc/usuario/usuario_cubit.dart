import 'package:estados/models/user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'usuarios_state.dart';

class UsuarioCubit extends Cubit<UsuarioState> {
  UsuarioCubit() : super(UsuarioInitial());
  void seleccionarUsuario(User user) {
    emit(UsuarioActivo(user));
  }

  void cambiarEdad(int edad) {
    final currentState = state;
    if (currentState is UsuarioActivo) {
      final newUser = currentState.user.copyWith(edad: edad);
      emit(UsuarioActivo(newUser));
    }
  }

  void addProfesion() {
    final currentState = state;
    if (currentState is UsuarioActivo) {
      final number = currentState.user.profesiones.length + 1;
      final profesiones = [
        ...currentState.user.profesiones,
        'Nueva Profesion $number',
      ];
      final newUser = currentState.user.copyWith(profesiones: profesiones);
      emit(UsuarioActivo(newUser));
    }
  }

  void borrarUsuario() {
    emit(UsuarioInitial());
  }
}
