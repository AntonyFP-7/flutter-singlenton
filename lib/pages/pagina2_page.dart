import 'package:estados/bloc/usuario/usuario_cubit.dart';
import 'package:estados/models/user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Pagina2Page extends StatelessWidget {
  const Pagina2Page({super.key});
  @override
  Widget build(BuildContext context) {
    final userCubit = context.read<UsuarioCubit>();

    return Scaffold(
      appBar: AppBar(
        title: /*  userService.existeUsuario
            ? Text('Usuario: ${userService.user.nombre}')
            : */ const Text(
          'Pagina 2',
        ),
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
               userCubit.seleccionarUsuario(nuevoUsuario);
              },
              color: Colors.blue,
              child: Text('Establecer usuario'),
            ),

            MaterialButton(
              onPressed: () {
                // Acción al presionar el botón
                userCubit.cambiarEdad(35);
              },
              color: Colors.blue,
              child: Text('Cambiar edad'),
            ),
            MaterialButton(
              onPressed: () {
                // Acción al presionar el botón
                userCubit.addProfesion();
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
