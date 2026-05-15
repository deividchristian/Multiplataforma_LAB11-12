import 'package:flutter/material.dart';
import 'package:seccion_a_app/screens/perfil_screen.dart';
import 'package:seccion_a_app/screens/registrar_alumno_screen.dart';
import 'package:seccion_a_app/screens/listar_alumno_screen.dart';
import 'package:seccion_a_app/screens/registro_tareas_screen.dart';
import 'package:seccion_a_app/screens/faq_screen.dart';

class MenuTareasScreen extends StatelessWidget {
  const MenuTareasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PANEL DE CONTROL'), automaticallyImplyLeading: false),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          _buildMenuCard(context, Icons.person, 'Mi Perfil', 'Información académica', const PerfilScreen()),
          _buildMenuCard(context, Icons.person_add_alt_1, 'Matricular Alumno', 'Nuevos ingresos', const RegistrarAlumnoScreen()),
          _buildMenuCard(context, Icons.storage, 'Base de Datos Alumnos', 'Directorio completo', const ListarAlumnoScreen()),
          _buildMenuCard(context, Icons.memory, 'Gestor de Tareas', 'Asignaciones técnicas', const RegistroTareasScreen()),
          _buildMenuCard(context, Icons.support_agent, 'Soporte y FAQ', 'Resolución de dudas', const FaqScreen()),
          const SizedBox(height: 20),
          Card(
            color: Colors.redAccent.withOpacity(0.1),
            child: ListTile(
              leading: const Icon(Icons.power_settings_new, color: Colors.redAccent),
              title: const Text('Desconectar Sistema', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
              onTap: () => Navigator.of(context).popUntil((route) => route.isFirst),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, IconData icon, String title, String subtitle, Widget screen) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: const Color(0xFF00E5FF).withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, size: 28),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white30),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => screen)),
      ),
    );
  }
}