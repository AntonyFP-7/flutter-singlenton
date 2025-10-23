import 'dart:async';

import 'package:estados/models/User.dart';

class _UserService {
  // Propiedades del usuario
  User? _user;

  final StreamController<User> _userStreamController =
      StreamController<User>.broadcast();

  User? get user => _user;

  bool get existUser => _user != null ? true : false;

  Stream<User> get userStream => _userStreamController.stream;

  void setUser(User user) {
    _user = user;
    _userStreamController.add(user);
  }

  //cambiar edad
  void changeAge(int edad) {
    if (!existUser) return;
    _user!.edad = edad;
    _userStreamController.add(_user!);
  }

  //cambiar nombre
  void changeName(String nombre) {
    if (!existUser) return;
    _user!.nombre = nombre;
  }

  dispose() {
    _userStreamController.close();
  }
}

final userService = _UserService();
