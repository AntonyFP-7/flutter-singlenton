import 'package:estados/models/user.dart';
import 'package:get/get.dart';

class UsuarioController extends GetxController {
  var existeUsuario = false.obs;
  var usuario = User().obs;

  get profesionesCount {
    return usuario.value.profesiones.length;
  }

  void setUser(User nuevoUsuario) {
    usuario.value = nuevoUsuario;
    existeUsuario.value = true;
  }

  void changeAge(int nuevaEdad) {
    //if (!existeUsuario.value) return;
    //usuario.value = usuario.value.copyWith(edad: nuevaEdad);
    usuario.update((val) {
      val!.edad = nuevaEdad;
    });
  }

  void addProfession(String nuevaProfesion) {
    //if (!existeUsuario.value) return;
    /*     final profesiones = [
      ...usuario.value.profesiones,
      'Nueva Profesion ${usuario.value.profesiones.length + 1}',
    ]; */
    // usuario.value = usuario.value.copyWith(profesiones: profesiones);
    usuario.update((val) {
      final profesiones = [
        ...val!.profesiones,
       nuevaProfesion,
      ];
      val.profesiones = profesiones;
    });
  }
}
