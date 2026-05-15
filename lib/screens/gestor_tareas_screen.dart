import 'package:flutter/material.dart';
import 'package:seccion_a_app/screens/registro_usuario_screen.dart';

class GestorTareasScreen extends StatelessWidget {
  const GestorTareasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF1E293B),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00E5FF).withOpacity(0.2),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: const Icon(Icons.biotech, size: 90, color: Color(0xFF00E5FF)),
              ),
              const SizedBox(height: 40),
              const Text(
                'TECSUP',
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, letterSpacing: 5, color: Colors.white),
              ),
              const Text(
                'PORTAL TECNOLÓGICO',
                style: TextStyle(fontSize: 14, letterSpacing: 3, color: Color(0xFF00E5FF)),
              ),
              const SizedBox(height: 80),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const RegistroUsuarioScreen()));
                  },
                  child: const Text('ACCEDER AL SISTEMA'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}