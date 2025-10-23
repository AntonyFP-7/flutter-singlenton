import 'package:estados/models/User.dart';
import 'package:flutter/material.dart';

class UserService with ChangeNotifier {
  // Propiedades del usuario
  User? _user;
  User get user => _user!;
  bool get existeUsuario => _user != null ? true : false;

  set setUser(User usuario) {
    _user = usuario;
    notifyListeners();
  }

  void changeAge(int edad) {
    _user!.edad = edad;
    notifyListeners();
  }

  void addProfession(String profesion) {
    _user?.profesiones.add(profesion);
    notifyListeners();
  }

  void removerUser() {
    _user = null;
    notifyListeners();
  }
}
