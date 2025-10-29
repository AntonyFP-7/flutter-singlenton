import 'package:estados/controllers/usuario_controller.dart';
import 'package:estados/models/user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Pagina1Page extends StatelessWidget {
  const Pagina1Page({super.key});

  @override
  Widget build(BuildContext context) {
    final userCtrl = Get.put(UsuarioController());
    return Scaffold(
      appBar: AppBar(title: const Text('Pagina 1')),
      body: Obx(
        () => userCtrl.existeUsuario.value
            ? InformacionBody(user: userCtrl.usuario.value)
            : const Center(child: Text('No hay usuario seleccionado')),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.navigate_next),
        //onPressed: () => Navigator.pushNamed(context, 'pagina2'),
        onPressed: () => Get.toNamed('pagina2'),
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
            leading: Icon(Icons.add_a_photo),
            title: Text('Profesion 2'),
            subtitle: Text('Soy un subtitulo'),
            trailing: Icon(Icons.arrow_forward_ios),
          ), */
          ...user.profesiones.map(
            (profesion) => ListTile(
              leading: Icon(Icons.add_a_photo),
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
