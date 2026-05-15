import 'package:flutter/material.dart';

class RegistrarAlumnoScreen extends StatelessWidget {
  const RegistrarAlumnoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NUEVO REGISTRO')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Datos del Estudiante', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 8),
            const Text('Ingrese la información en la base de datos.', style: TextStyle(color: Colors.white54)),
            const SizedBox(height: 30),
            const TextField(decoration: InputDecoration(labelText: 'DNI / Pasaporte', prefixIcon: Icon(Icons.badge))),
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(labelText: 'Nombres', prefixIcon: Icon(Icons.person))),
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(labelText: 'Apellidos', prefixIcon: Icon(Icons.people))),
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(labelText: 'Carrera Profesional', prefixIcon: Icon(Icons.memory))),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('PROCESAR MATRÍCULA'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}