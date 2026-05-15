import 'package:flutter/material.dart';
import 'package:seccion_a_app/screens/menu_tareas_screen.dart';

class RegistroUsuarioScreen extends StatelessWidget {
  const RegistroUsuarioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Autenticación',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 10),
              const Text(
                'Valida tus credenciales institucionales',
                style: TextStyle(fontSize: 16, color: Colors.white54),
              ),
              const SizedBox(height: 40),
              const TextField(
                decoration: InputDecoration(labelText: 'Usuario / Código', prefixIcon: Icon(Icons.person_outline)),
              ),
              const SizedBox(height: 20),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(labelText: 'Contraseña', prefixIcon: Icon(Icons.lock_outline)),
              ),
              const SizedBox(height: 50),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const MenuTareasScreen()));
                  },
                  child: const Text('VERIFICAR E INGRESAR'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}