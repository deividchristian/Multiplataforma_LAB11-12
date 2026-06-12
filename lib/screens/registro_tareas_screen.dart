import 'dart:ui';

import 'package:flutter/cupertino.dart';

class RegistroTareasScreen extends StatelessWidget {
  const RegistroTareasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF0F172A),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF0F172A),
        border: null,
        middle: Text(
          'WORKFLOW',
          style: TextStyle(
            color: Color(0xFF00E5FF),
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: CupertinoTextField(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        placeholder: 'Añadir nueva tarea o proyecto...',
                        placeholderStyle: const TextStyle(color: CupertinoColors.systemGrey),
                        prefix: const Padding(
                          padding: EdgeInsets.only(left: 16.0),
                          child: Icon(CupertinoIcons.add_circled_solid, color: Color(0xFF00E5FF)),
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        style: const TextStyle(color: CupertinoColors.white),
                      ),
                    ),
                    const SizedBox(width: 10),
                    CupertinoButton.filled(
                      padding: const EdgeInsets.all(12),
                      borderRadius: BorderRadius.circular(15),
                      onPressed: () {},
                      child: const Icon(CupertinoIcons.paperplane_fill, color: Color(0xFF0F172A)),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  children: [
                    _buildTaskItem('Laboratorio 07_08 Flutter', 'Desarrollo de Apps', 'Crítica', CupertinoColors.destructiveRed),
                    _buildTaskItem('Entrenar Modelo de IA', 'Inteligencia Artificial', 'Media', CupertinoColors.activeOrange),
                    _buildTaskItem('Script Python para LDR', 'Internet de las Cosas', 'Alta', CupertinoColors.destructiveRed),
                    _buildTaskItem('Validación de Token GitHub', 'Herramientas IT', 'Baja', CupertinoColors.activeGreen),
                    _buildTaskItem('Prototipo en Figma', 'Diseño UX/UI', 'Media', CupertinoColors.activeOrange),
                    _buildTaskItem('Despliegue de Servidor web', 'Cloud Computing', 'Crítica', CupertinoColors.destructiveRed),
                    _buildTaskItem('Mantenimiento UptimeRobot', 'Redes', 'Baja', CupertinoColors.activeGreen),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTaskItem(String title, String course, String priority, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(CupertinoIcons.cube_box_fill, color: color, size: 30),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: CupertinoColors.white)),
                const SizedBox(height: 4),
                Text(course, style: const TextStyle(color: CupertinoColors.systemGrey, fontSize: 13)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15), 
              borderRadius: BorderRadius.circular(10)
            ),
            child: Text(
              priority, 
              style: TextStyle(
                color: color, 
                fontSize: 11, 
                fontWeight: FontWeight.bold, 
                letterSpacing: 1
              )
            ),
          ),
        ],
      ),
    );
  }
}