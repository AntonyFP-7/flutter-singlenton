import 'package:estados/bloc/user/user_bloc.dart';
import 'package:estados/models/user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Pagina2Page extends StatelessWidget {
  const Pagina2Page({super.key});
  @override
  Widget build(BuildContext context) {
    final userBloc = BlocProvider.of<UserBloc>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Pagina 2')),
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
                userBloc.add(ActivateUser(nuevoUsuario));
              },
              color: Colors.blue,
              child: Text('Establecer usuario'),
            ),

            MaterialButton(
              onPressed: () {
                // Acción al presionar el botón
                userBloc.add(ChangeUserAge(35));
              },
              color: Colors.blue,
              child: Text('Cambiar edad'),
            ),
            MaterialButton(
              onPressed: () {
                // Acción al presionar el botón
                userBloc.add(AddUserProfession());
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
