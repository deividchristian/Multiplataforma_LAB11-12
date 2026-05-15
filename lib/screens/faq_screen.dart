import 'package:flutter/material.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BASE DE CONOCIMIENTO')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildFaqItem('¿Cómo sincronizo mis tareas con la nube?', 'El sistema TECSUP guarda automáticamente el progreso. Si estás offline, se subirá al recuperar la conexión.'),
          _buildFaqItem('¿Es posible modificar un perfil de alumno?', 'Sí, pero requiere permisos de Nivel 2 (Administrador). Los estudiantes solo tienen acceso de lectura al directorio.'),
          _buildFaqItem('¿Qué significa la prioridad "Crítica" en Workflow?', 'Se asigna a entregables que vencen en menos de 24 horas o que afectan directamente la nota del ciclo.'),
          _buildFaqItem('¿Cómo accedo al material de los laboratorios?', 'Debes dirigirte a la Intranet principal. Esta app está enfocada exclusivamente en gestión de identidad y tareas.'),
          _buildFaqItem('El servidor está caído, ¿qué hago?', 'Comunícate inmediatamente con el soporte de TI del Campus Santa Anita al anexo 404.'),
          _buildFaqItem('¿Cómo recupero mis credenciales?', 'Dirígete al portal principal de TECSUP y selecciona "Olvidé mi contraseña" o acércate a soporte técnico presencial.'),
        ],
      ),
    );
  }

  Widget _buildFaqItem(String question, String answer) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: ExpansionTile(
        iconColor: const Color(0xFF00E5FF),
        collapsedIconColor: Colors.white54,
        title: Text(question, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A).withOpacity(0.5),
              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20)),
            ),
            child: Text(answer, style: const TextStyle(color: Colors.white70, height: 1.6)),
          )
        ],
      ),
    );
  }
}