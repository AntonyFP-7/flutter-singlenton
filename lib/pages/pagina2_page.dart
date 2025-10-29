import 'package:estados/controllers/usuario_controller.dart';
import 'package:estados/models/user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Pagina2Page extends StatelessWidget {
  const Pagina2Page({super.key});

  @override
  Widget build(BuildContext context) {
    final userCtrl = Get.find<UsuarioController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Pagina 2')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              onPressed: () {
                // Acción al presionar el botón
                final newUser = User(
                  nombre: 'Antony',
                  edad: 29,
                  profesiones: ['Developer', 'Designer'],
                );
                userCtrl.setUser(newUser);
                Get.snackbar(
                  'Usuario establecido',
                  'Se ha creado el usuario ${newUser.nombre}',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.green.withValues(alpha: 0.1),
                );
              },
              color: Colors.blue,
              child: Text('Establecer usuario'),
            ),

            MaterialButton(
              onPressed: () {
                // Acción al presionar el botón
                userCtrl.changeAge(20);
              },
              color: Colors.blue,
              child: Text('Cambiar edad'),
            ),
            MaterialButton(
              onPressed: () {
                // Acción al presionar el botón
                userCtrl.addProfession(
                  "Profecion #${userCtrl.profesionesCount + 1}",
                );
                Get.snackbar(
                  'Profesion agregada',
                  'Se ha agregado una nueva profesion',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              color: Colors.blue,
              child: Text('Agregar profesion'),
            ),
            MaterialButton(
              onPressed: () {
                Get.changeTheme(
                  Get.isDarkMode ? ThemeData.light() : ThemeData.dark(),
                );
              },
              color: Colors.blue,
              child: Text("Cambiar tema"),
            ),
          ],
        ),
      ),
    );
  }
}
