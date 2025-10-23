import 'package:estados/models/User.dart';
import 'package:estados/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Pagina1Page extends StatelessWidget {
  const Pagina1Page({super.key});

  @override
  Widget build(BuildContext context) {
    final userService = Provider.of<UserService>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagina 1'),
        actions: [
          IconButton(
            onPressed: userService.removerUser,
            icon: Icon(Icons.exit_to_app),
          ),
        ],
      ),
      body: userService.existeUsuario
          ? InformacionBody(user: userService.user)
          : const Center(child: Text('No hay usuario seleccionado')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.navigate_next),
        onPressed: () => Navigator.pushNamed(context, 'pagina2'),
      ),
    );
  }
}

class InformacionBody extends StatelessWidget {
  final User user;
  const InformacionBody({super.key, required this.user});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            'General',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.accessibility_new),
            title: Text('Nombre: ${user.nombre}'),
            subtitle: Text('Soy un subtitulo'),
            trailing: Icon(Icons.arrow_forward_ios),
          ),
          ListTile(
            leading: Icon(Icons.account_balance),
            title: Text('Edad: ${user.edad}'),
            subtitle: Text('Soy un subtitulo'),
            trailing: Icon(Icons.arrow_forward_ios),
          ),
          Text(
            'Profesiones',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
          Divider(),
          /* ListTile(
            leading: Icon(Icons.adb),
            title: Text('Profesion 1'),
            subtitle: Text('Soy un subtitulo'),
            trailing: Icon(Icons.arrow_forward_ios),
          ), */
          ...user.profesiones.map(
            (profesion) => ListTile(
              leading: Icon(Icons.adb),
              title: Text(profesion),
              subtitle: Text('Soy un subtitulo'),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ),
        ],
      ),
    );
  }
}
