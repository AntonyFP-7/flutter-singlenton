import 'package:estados/models/User.dart';
import 'package:estados/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Pagina2Page extends StatelessWidget {
  const Pagina2Page({super.key});

  @override
  Widget build(BuildContext context) {
    final userService = Provider.of<UserService>(context);
    return Scaffold(
      appBar: AppBar(
        title: userService.existeUsuario
            ? Text('Usuario: ${userService.user.nombre}')
            : const Text('Pagina 2'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              onPressed: () {
                // Acción al presionar el botón
                final nuevoUsuario = User(
                  nombre: 'Juan',
                  edad: 30,
                  profesiones: ['Developer', 'Designer'],
                );
                userService.setUser = nuevoUsuario;
              },
              color: Colors.blue,
              child: Text('Establecer usuario'),
            ),

            MaterialButton(
              onPressed: () {
                // Acción al presionar el botón
                userService.changeAge(35);
              },
              color: Colors.blue,
              child: Text('Cambiar edad'),
            ),
            MaterialButton(
              onPressed: () {
                // Acción al presionar el botón
                userService.addProfession('Architect');
              },
              color: Colors.blue,
              child: Text('Agregar profesion'),
            ),
          ],
        ),
      ),
    );
  }
}
