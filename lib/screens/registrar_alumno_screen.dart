import 'package:flutter/cupertino.dart';

class RegistrarAlumnoScreen extends StatelessWidget {
  const RegistrarAlumnoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF0F172A),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF0F172A),
        border: null,
        middle: Text(
          'NUEVO REGISTRO',
          style: TextStyle(
            color: Color(0xFF00E5FF),
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Datos del Estudiante', 
                style: TextStyle(
                  fontSize: 24, 
                  fontWeight: FontWeight.bold, 
                  color: CupertinoColors.white
                )
              ),
              const SizedBox(height: 8),
              const Text(
                'Ingrese la información en la base de datos.', 
                style: TextStyle(color: CupertinoColors.systemGrey)
              ),
              const SizedBox(height: 30),
              
              _buildCupertinoTextField('DNI / Pasaporte', CupertinoIcons.person_crop_rectangle),
              const SizedBox(height: 20),
              _buildCupertinoTextField('Nombres', CupertinoIcons.person),
              const SizedBox(height: 20),
              _buildCupertinoTextField('Apellidos', CupertinoIcons.person_2),
              const SizedBox(height: 20),
              _buildCupertinoTextField('Carrera Profesional', CupertinoIcons.briefcase_fill),
              
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: CupertinoButton.filled(
                  borderRadius: BorderRadius.circular(15),
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'PROCESAR MATRÍCULA',
                    style: TextStyle(
                      fontWeight: FontWeight.bold, 
                      letterSpacing: 1, 
                      color: Color(0xFF0F172A)
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Método auxiliar para no repetir código en los TextFields
  Widget _buildCupertinoTextField(String placeholder, IconData icon) {
    return CupertinoTextField(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      placeholder: placeholder,
      placeholderStyle: const TextStyle(color: CupertinoColors.systemGrey),
      prefix: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Icon(icon, color: const Color(0xFF00E5FF)),
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(15),
      ),
      style: const TextStyle(color: CupertinoColors.white),
    );
  }
}