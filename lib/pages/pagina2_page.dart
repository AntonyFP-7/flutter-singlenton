import 'package:estados/models/User.dart';
import 'package:estados/services/user_service.dart';
import 'package:flutter/material.dart';

class Pagina2Page extends StatelessWidget {
  const Pagina2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: StreamBuilder<User>(
          stream: userService.userStream,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Text('No hay informacion del usuario');
            }

            final user = snapshot.data!;

            return Text('Usuario: ${user.nombre}, ${user.edad} años');
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              onPressed: () {
                // Acción al presionar el botón
                userService.setUser(
                  User(
                    nombre: 'Juan',
                    edad: 30,
                    profesiones: ['Ingeniero', 'Diseñador'],
                  ),
                );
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
